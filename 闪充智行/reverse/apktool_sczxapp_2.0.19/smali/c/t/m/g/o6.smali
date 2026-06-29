.class public final Lc/t/m/g/o6;
.super Ljava/lang/Object;
.source "TML"

# interfaces
.implements Landroid/location/LocationListener;
.implements Lcom/tencent/tencentmap/lbssdk/officialservice/TxGposListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lc/t/m/g/o6$b;,
        Lc/t/m/g/o6$a;
    }
.end annotation


# static fields
.field public static L:Z

.field public static M:Landroid/location/Location;

.field public static N:Landroid/location/Location;


# instance fields
.field public A:J

.field public B:Lc/t/m/g/o6$a;

.field public C:Landroid/location/LocationManager;

.field public volatile D:Landroid/location/Location;

.field public E:Lc/t/m/g/v0;

.field public F:Lc/t/m/g/o6$b;

.field public G:Lc/t/m/g/v6;

.field public H:Landroid/os/Handler;

.field public final I:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public J:J

.field public final K:[D

.field public final a:Lc/t/m/g/v5;

.field public final b:Lc/t/m/g/w5;

.field public c:Ljava/util/concurrent/atomic/AtomicInteger;

.field public volatile d:Landroid/location/GpsStatus;

.field public volatile e:Ljava/lang/Object;

.field public volatile f:Landroid/location/Location;

.field public g:Landroid/location/Location;

.field public h:J

.field public volatile i:J

.field public volatile j:J

.field public volatile k:J

.field public l:J

.field public m:Z

.field public n:Z

.field public o:Ljava/util/concurrent/atomic/AtomicInteger;

.field public p:Ljava/util/concurrent/atomic/AtomicInteger;

.field public q:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field public volatile r:Z

.field public volatile s:Z

.field public t:Lc/t/m/g/o6;

.field public u:J

.field public v:J

.field public w:J

.field public x:I

.field public y:Z

.field public z:Lc/t/m/g/g6;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    const/4 v0, 0x0

    .line 19
    sput-object v0, Lc/t/m/g/o6;->M:Landroid/location/Location;

    .line 20
    sput-object v0, Lc/t/m/g/o6;->N:Landroid/location/Location;

    return-void
.end method

.method public constructor <init>(Lc/t/m/g/v5;Z)V
    .locals 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/16 v1, 0x400

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lc/t/m/g/o6;->c:Ljava/util/concurrent/atomic/AtomicInteger;

    const-wide/16 v0, 0x0

    .line 10
    iput-wide v0, p0, Lc/t/m/g/o6;->i:J

    .line 11
    iput-wide v0, p0, Lc/t/m/g/o6;->j:J

    .line 12
    iput-wide v0, p0, Lc/t/m/g/o6;->k:J

    const-wide/16 v2, 0x3e8

    .line 13
    iput-wide v2, p0, Lc/t/m/g/o6;->l:J

    const/4 v2, 0x0

    .line 17
    iput-boolean v2, p0, Lc/t/m/g/o6;->m:Z

    .line 18
    iput-boolean v2, p0, Lc/t/m/g/o6;->n:Z

    .line 20
    new-instance v3, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v3, v2}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v3, p0, Lc/t/m/g/o6;->o:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 21
    new-instance v3, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v3, v2}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v3, p0, Lc/t/m/g/o6;->p:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 22
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p0, Lc/t/m/g/o6;->q:Ljava/util/ArrayList;

    const/4 v3, 0x1

    .line 25
    iput-boolean v3, p0, Lc/t/m/g/o6;->s:Z

    .line 32
    iput v2, p0, Lc/t/m/g/o6;->x:I

    .line 33
    iput-boolean v2, p0, Lc/t/m/g/o6;->y:Z

    const-wide/16 v2, -0x1

    .line 42
    iput-wide v2, p0, Lc/t/m/g/o6;->A:J

    .line 50
    new-instance v2, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v2, p0, Lc/t/m/g/o6;->I:Ljava/util/concurrent/ConcurrentHashMap;

    .line 52
    iput-wide v0, p0, Lc/t/m/g/o6;->J:J

    const/4 v0, 0x2

    .line 247
    new-array v0, v0, [D

    iput-object v0, p0, Lc/t/m/g/o6;->K:[D

    .line 248
    iput-object p1, p0, Lc/t/m/g/o6;->a:Lc/t/m/g/v5;

    .line 249
    invoke-virtual {p1}, Lc/t/m/g/v5;->a()Lc/t/m/g/w5;

    move-result-object v0

    iput-object v0, p0, Lc/t/m/g/o6;->b:Lc/t/m/g/w5;

    .line 250
    new-instance v0, Landroid/location/Location;

    const-string v1, "gps"

    invoke-direct {v0, v1}, Landroid/location/Location;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lc/t/m/g/o6;->g:Landroid/location/Location;

    .line 251
    invoke-static {}, Lc/t/m/g/g6;->a()Lc/t/m/g/g6;

    move-result-object v0

    iput-object v0, p0, Lc/t/m/g/o6;->z:Lc/t/m/g/g6;

    .line 252
    iput-object p0, p0, Lc/t/m/g/o6;->t:Lc/t/m/g/o6;

    .line 253
    invoke-virtual {p1}, Lc/t/m/g/v5;->e()Landroid/location/LocationManager;

    move-result-object p1

    iput-object p1, p0, Lc/t/m/g/o6;->C:Landroid/location/LocationManager;

    .line 254
    new-instance p1, Lc/t/m/g/v0;

    invoke-direct {p1}, Lc/t/m/g/v0;-><init>()V

    iput-object p1, p0, Lc/t/m/g/o6;->E:Lc/t/m/g/v0;

    const-string p1, "TxGpsProvider"

    if-eqz p2, :cond_1

    .line 256
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p2

    if-eqz p2, :cond_0

    const-string p2, "init TxRtkProvider"

    invoke-static {p1, p2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 257
    :cond_0
    new-instance p1, Lc/t/m/g/v6;

    invoke-direct {p1}, Lc/t/m/g/v6;-><init>()V

    iput-object p1, p0, Lc/t/m/g/o6;->G:Lc/t/m/g/v6;

    return-void

    .line 259
    :cond_1
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p2

    if-eqz p2, :cond_2

    const-string p2, "didn\'t init TxRtkProvider"

    invoke-static {p1, p2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public static synthetic A(Lc/t/m/g/o6;)J
    .locals 2

    .line 1
    iget-wide v0, p0, Lc/t/m/g/o6;->j:J

    return-wide v0
.end method

.method public static synthetic B(Lc/t/m/g/o6;)J
    .locals 2

    .line 1
    iget-wide v0, p0, Lc/t/m/g/o6;->k:J

    return-wide v0
.end method

.method public static synthetic a(Lc/t/m/g/o6;Landroid/location/Location;)I
    .locals 0

    .line 3
    invoke-virtual {p0, p1}, Lc/t/m/g/o6;->a(Landroid/location/Location;)I

    move-result p0

    return p0
.end method

.method public static synthetic a(Lc/t/m/g/o6;J)J
    .locals 0

    .line 4
    iput-wide p1, p0, Lc/t/m/g/o6;->A:J

    return-wide p1
.end method

.method public static synthetic a(Lc/t/m/g/o6;Lc/t/m/g/o6$b;)Lc/t/m/g/o6$b;
    .locals 0

    .line 7
    iput-object p1, p0, Lc/t/m/g/o6;->F:Lc/t/m/g/o6$b;

    return-object p1
.end method

.method public static synthetic a(Lc/t/m/g/o6;)Ljava/util/concurrent/ConcurrentHashMap;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/o6;->I:Ljava/util/concurrent/ConcurrentHashMap;

    return-object p0
.end method

.method public static a(Landroid/location/Location;DDI)V
    .locals 2

    .line 188
    invoke-virtual {p0}, Landroid/location/Location;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    if-nez v0, :cond_0

    .line 190
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    :cond_0
    const-string v1, "lat"

    .line 192
    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    const-string p1, "lng"

    .line 193
    invoke-virtual {v0, p1, p3, p4}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    const-string p1, "rssi"

    .line 194
    invoke-virtual {v0, p1, p5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 195
    invoke-virtual {p0, v0}, Landroid/location/Location;->setExtras(Landroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic a(Lc/t/m/g/o6;JLjava/lang/String;)V
    .locals 0

    .line 8
    invoke-virtual {p0, p1, p2, p3}, Lc/t/m/g/o6;->a(JLjava/lang/String;)V

    return-void
.end method

.method public static synthetic a(Lc/t/m/g/o6;Z)V
    .locals 0

    .line 5
    invoke-virtual {p0, p1}, Lc/t/m/g/o6;->a(Z)V

    return-void
.end method

.method public static a(Lc/t/m/g/v5;)V
    .locals 11

    const-string v0, "TxGpsProvider"

    const-string v1, "getLastSystemGpsLocation, gpsCache_02:"

    const-string v2, "getLastSystemGpsLocation, gpsCache_84:"

    .line 213
    :try_start_0
    invoke-virtual {p0}, Lc/t/m/g/v5;->e()Landroid/location/LocationManager;

    move-result-object v3

    const-string v4, "gps"

    invoke-virtual {v3, v4}, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;

    move-result-object v5

    if-eqz v5, :cond_1

    .line 214
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v5}, Landroid/location/Location;->getTime()J

    move-result-wide v6

    sub-long/2addr v3, v6

    const-wide/16 v6, 0x4e20

    cmp-long v8, v3, v6

    if-gez v8, :cond_1

    .line 215
    invoke-static {p0, v5}, Lc/t/m/g/o6;->b(Lc/t/m/g/v5;Landroid/location/Location;)Z

    move-result p0

    .line 216
    invoke-static {v5}, Lc/t/m/g/m8;->a(Landroid/location/Location;)Z

    move-result v3

    if-eqz v3, :cond_1

    if-nez p0, :cond_1

    .line 218
    sget-boolean p0, Lc/t/m/g/o6;->L:Z

    if-eqz p0, :cond_0

    invoke-virtual {v5}, Landroid/location/Location;->getLatitude()D

    move-result-wide v3

    invoke-virtual {v5}, Landroid/location/Location;->getLongitude()D

    move-result-wide v6

    invoke-static {v3, v4, v6, v7}, Lc/t/m/g/w3;->a(DD)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x2

    .line 219
    new-array p0, p0, [D

    .line 220
    invoke-static {v5, p0}, Lc/t/m/g/m8;->a(Landroid/location/Location;[D)Z

    const/4 v2, 0x0

    .line 221
    aget-wide v6, p0, v2

    const/4 v2, 0x1

    aget-wide v8, p0, v2

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Lc/t/m/g/o6;->a(Landroid/location/Location;DDI)V

    .line 222
    sput-object v5, Lc/t/m/g/o6;->N:Landroid/location/Location;

    .line 223
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p0

    if-eqz p0, :cond_1

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lc/t/m/g/o6;->N:Landroid/location/Location;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 225
    :cond_0
    invoke-virtual {v5}, Landroid/location/Location;->getLatitude()D

    move-result-wide v6

    invoke-virtual {v5}, Landroid/location/Location;->getLongitude()D

    move-result-wide v8

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Lc/t/m/g/o6;->a(Landroid/location/Location;DDI)V

    .line 226
    sput-object v5, Lc/t/m/g/o6;->M:Landroid/location/Location;

    .line 227
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p0

    if-eqz p0, :cond_1

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lc/t/m/g/o6;->M:Landroid/location/Location;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    nop

    .line 232
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "getLastSystemGpsLocation error"

    invoke-static {v0, p0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public static synthetic a()Z
    .locals 1

    .line 2
    sget-boolean v0, Lc/t/m/g/o6;->L:Z

    return v0
.end method

.method public static synthetic a(Lc/t/m/g/o6;Landroid/location/Location;Landroid/location/Location;)Z
    .locals 0

    .line 9
    invoke-virtual {p0, p1, p2}, Lc/t/m/g/o6;->a(Landroid/location/Location;Landroid/location/Location;)Z

    move-result p0

    return p0
.end method

.method public static synthetic a(Lc/t/m/g/v5;Landroid/location/Location;)Z
    .locals 0

    .line 6
    invoke-static {p0, p1}, Lc/t/m/g/o6;->b(Lc/t/m/g/v5;Landroid/location/Location;)Z

    move-result p0

    return p0
.end method

.method public static synthetic b(Lc/t/m/g/o6;J)J
    .locals 0

    .line 3
    iput-wide p1, p0, Lc/t/m/g/o6;->J:J

    return-wide p1
.end method

.method public static synthetic b(Lc/t/m/g/o6;)Lc/t/m/g/v5;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/o6;->a:Lc/t/m/g/v5;

    return-object p0
.end method

.method public static synthetic b(Lc/t/m/g/o6;Landroid/location/Location;)V
    .locals 0

    .line 2
    invoke-virtual {p0, p1}, Lc/t/m/g/o6;->b(Landroid/location/Location;)V

    return-void
.end method

.method public static synthetic b(Lc/t/m/g/o6;Z)Z
    .locals 0

    .line 4
    iput-boolean p1, p0, Lc/t/m/g/o6;->s:Z

    return p1
.end method

.method public static b(Lc/t/m/g/v5;Landroid/location/Location;)Z
    .locals 3

    .line 49
    const-string v0, "TxGpsProvider"

    invoke-static {}, Lc/t/m/g/e6;->b()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return v2

    .line 53
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lc/t/m/g/v5;->e()Landroid/location/LocationManager;

    move-result-object p0

    const-string v1, "gps"

    invoke-virtual {p0, v1}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result p0

    const/4 v1, 0x1

    if-nez p0, :cond_2

    .line 55
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "reason: isProviderEnabled false"

    invoke-static {v0, p0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return v1

    .line 60
    :cond_2
    invoke-virtual {p1}, Landroid/location/Location;->isFromMockProvider()Z

    move-result p0

    if-eqz p0, :cond_4

    .line 61
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p0

    if-eqz p0, :cond_3

    const-string p0, "reason: isFromMockProvider"

    invoke-static {v0, p0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    return v1

    :catchall_0
    move-exception p0

    .line 66
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-virtual {p0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    return v2
.end method

.method public static synthetic c(Lc/t/m/g/o6;)I
    .locals 0

    .line 1
    iget p0, p0, Lc/t/m/g/o6;->x:I

    return p0
.end method

.method public static synthetic c(Lc/t/m/g/o6;J)J
    .locals 0

    .line 2
    iput-wide p1, p0, Lc/t/m/g/o6;->v:J

    return-wide p1
.end method

.method public static synthetic c(Lc/t/m/g/o6;Landroid/location/Location;)Landroid/location/Location;
    .locals 0

    .line 3
    iput-object p1, p0, Lc/t/m/g/o6;->D:Landroid/location/Location;

    return-object p1
.end method

.method public static synthetic c(Lc/t/m/g/o6;Z)Z
    .locals 0

    .line 4
    iput-boolean p1, p0, Lc/t/m/g/o6;->m:Z

    return p1
.end method

.method public static synthetic d(Lc/t/m/g/o6;J)J
    .locals 0

    .line 2
    iput-wide p1, p0, Lc/t/m/g/o6;->h:J

    return-wide p1
.end method

.method public static synthetic d(Lc/t/m/g/o6;Landroid/location/Location;)Landroid/location/Location;
    .locals 0

    .line 3
    iput-object p1, p0, Lc/t/m/g/o6;->f:Landroid/location/Location;

    return-object p1
.end method

.method public static synthetic d(Lc/t/m/g/o6;)V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lc/t/m/g/o6;->m()V

    return-void
.end method

.method public static synthetic e(Lc/t/m/g/o6;J)J
    .locals 0

    .line 2
    iput-wide p1, p0, Lc/t/m/g/o6;->w:J

    return-wide p1
.end method

.method public static synthetic e(Lc/t/m/g/o6;)Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/o6;->c:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object p0
.end method

.method public static synthetic f(Lc/t/m/g/o6;)J
    .locals 2

    .line 1
    iget-wide v0, p0, Lc/t/m/g/o6;->A:J

    return-wide v0
.end method

.method public static synthetic f(Lc/t/m/g/o6;J)J
    .locals 0

    .line 2
    iput-wide p1, p0, Lc/t/m/g/o6;->j:J

    return-wide p1
.end method

.method public static synthetic g(Lc/t/m/g/o6;J)J
    .locals 0

    .line 2
    iput-wide p1, p0, Lc/t/m/g/o6;->k:J

    return-wide p1
.end method

.method public static synthetic g(Lc/t/m/g/o6;)Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/o6;->o:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object p0
.end method

.method public static synthetic h(Lc/t/m/g/o6;)Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/o6;->p:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object p0
.end method

.method public static synthetic i(Lc/t/m/g/o6;)J
    .locals 2

    .line 1
    iget-wide v0, p0, Lc/t/m/g/o6;->J:J

    return-wide v0
.end method

.method public static synthetic j(Lc/t/m/g/o6;)Z
    .locals 0

    .line 1
    invoke-virtual {p0}, Lc/t/m/g/o6;->i()Z

    move-result p0

    return p0
.end method

.method public static synthetic k(Lc/t/m/g/o6;)Landroid/location/GpsStatus;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/o6;->d:Landroid/location/GpsStatus;

    return-object p0
.end method

.method public static synthetic l(Lc/t/m/g/o6;)Ljava/lang/Object;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/o6;->e:Ljava/lang/Object;

    return-object p0
.end method

.method public static synthetic m(Lc/t/m/g/o6;)Ljava/util/ArrayList;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/o6;->q:Ljava/util/ArrayList;

    return-object p0
.end method

.method public static synthetic n(Lc/t/m/g/o6;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lc/t/m/g/o6;->s:Z

    return p0
.end method

.method public static synthetic o(Lc/t/m/g/o6;)Lc/t/m/g/g6;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/o6;->z:Lc/t/m/g/g6;

    return-object p0
.end method

.method public static synthetic p(Lc/t/m/g/o6;)J
    .locals 2

    .line 1
    iget-wide v0, p0, Lc/t/m/g/o6;->u:J

    return-wide v0
.end method

.method public static synthetic q(Lc/t/m/g/o6;)J
    .locals 2

    .line 1
    iget-wide v0, p0, Lc/t/m/g/o6;->v:J

    return-wide v0
.end method

.method public static synthetic r(Lc/t/m/g/o6;)V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lc/t/m/g/o6;->l()V

    return-void
.end method

.method public static synthetic s(Lc/t/m/g/o6;)Landroid/location/Location;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/o6;->D:Landroid/location/Location;

    return-object p0
.end method

.method public static synthetic t(Lc/t/m/g/o6;)V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lc/t/m/g/o6;->k()V

    return-void
.end method

.method public static synthetic u(Lc/t/m/g/o6;)V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lc/t/m/g/o6;->j()V

    return-void
.end method

.method public static synthetic v(Lc/t/m/g/o6;)Lc/t/m/g/o6$b;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/o6;->F:Lc/t/m/g/o6$b;

    return-object p0
.end method

.method public static synthetic w(Lc/t/m/g/o6;)Landroid/os/Handler;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/o6;->H:Landroid/os/Handler;

    return-object p0
.end method

.method public static synthetic x(Lc/t/m/g/o6;)Lc/t/m/g/v0;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/o6;->E:Lc/t/m/g/v0;

    return-object p0
.end method

.method public static synthetic y(Lc/t/m/g/o6;)J
    .locals 2

    .line 1
    iget-wide v0, p0, Lc/t/m/g/o6;->w:J

    return-wide v0
.end method

.method public static synthetic z(Lc/t/m/g/o6;)Lc/t/m/g/v6;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/o6;->G:Lc/t/m/g/v6;

    return-object p0
.end method


# virtual methods
.method public final a(Ljava/lang/String;)D
    .locals 6

    .line 60
    invoke-static {p1}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    div-double v4, v0, v2

    .line 61
    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-int p1, v4

    int-to-double v4, p1

    mul-double v2, v2, v4

    sub-double/2addr v0, v2

    const-wide/high16 v2, 0x404e000000000000L    # 60.0

    div-double/2addr v0, v2

    add-double/2addr v4, v0

    return-wide v4
.end method

.method public final a(Landroid/location/Location;)I
    .locals 2

    .line 167
    invoke-virtual {p1}, Landroid/location/Location;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_0

    const-string v0, "rtk_stat"

    .line 171
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 172
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "0"

    .line 177
    :goto_0
    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 179
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "TxGpsProvider"

    const-string v1, "rtkStatus format err"

    invoke-static {v0, v1, p1}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public final a(I)V
    .locals 1

    .line 151
    iget-object v0, p0, Lc/t/m/g/o6;->B:Lc/t/m/g/o6$a;

    if-eqz v0, :cond_0

    .line 153
    invoke-virtual {p0, p1, v0}, Lc/t/m/g/o6;->a(ILc/t/m/g/o6$a;)V

    .line 154
    invoke-virtual {v0, p1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    :cond_0
    return-void
.end method

.method public final a(ILandroid/location/Location;I)V
    .locals 4

    const-string v0, "innerthread isalive:"

    .line 155
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/o6;->B:Lc/t/m/g/o6$a;

    if-eqz v1, :cond_1

    .line 157
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    const-string v2, "TxGpsProvider"

    :try_start_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 158
    :cond_0
    invoke-virtual {p0, p1, v1}, Lc/t/m/g/o6;->a(ILc/t/m/g/o6$a;)V

    .line 159
    invoke-virtual {v1, p1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    .line 160
    iput-object p2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 161
    iput p3, p1, Landroid/os/Message;->arg1:I

    .line 162
    invoke-virtual {v1, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 166
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "G"

    invoke-static {p2, p1}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public final a(ILc/t/m/g/o6$a;)V
    .locals 4

    .line 180
    :try_start_0
    iget-object v0, p0, Lc/t/m/g/o6;->I:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 181
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/16 v3, 0x64

    if-le v2, v3, :cond_0

    .line 182
    invoke-virtual {p2, p1}, Landroid/os/Handler;->removeMessages(I)V

    .line 183
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 185
    :cond_0
    iget-object p2, p0, Lc/t/m/g/o6;->I:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    :goto_0
    add-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p2, p1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 187
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p2

    if-eqz p2, :cond_2

    const-string p2, "TxGpsProvider"

    const-string v0, "countAndRemoveMsg error."

    invoke-static {p2, v0, p1}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_2
    return-void
.end method

.method public a(ILjava/lang/Object;)V
    .locals 5

    const-string v0, "mGpsStatus: "

    .line 120
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "e["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "G"

    invoke-static {v2, v1}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 v1, 0x1

    if-eq p1, v1, :cond_8

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-eq p1, v3, :cond_7

    const/4 v4, 0x3

    if-eq p1, v4, :cond_6

    const/4 v3, 0x4

    if-eq p1, v3, :cond_1

    return-void

    .line 132
    :cond_1
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x18

    if-ge p1, v3, :cond_3

    .line 133
    iget-object p1, p0, Lc/t/m/g/o6;->a:Lc/t/m/g/v5;

    invoke-virtual {p1}, Lc/t/m/g/v5;->e()Landroid/location/LocationManager;

    move-result-object p1

    .line 135
    :try_start_0
    iget-object p2, p0, Lc/t/m/g/o6;->d:Landroid/location/GpsStatus;

    invoke-virtual {p1, p2}, Landroid/location/LocationManager;->getGpsStatus(Landroid/location/GpsStatus;)Landroid/location/GpsStatus;

    move-result-object p1

    iput-object p1, p0, Lc/t/m/g/o6;->d:Landroid/location/GpsStatus;

    .line 136
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_5

    const-string p1, "TxGpsProvider"

    :try_start_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lc/t/m/g/o6;->d:Landroid/location/GpsStatus;

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 141
    :cond_3
    iput-object p2, p0, Lc/t/m/g/o6;->e:Ljava/lang/Object;

    .line 142
    invoke-virtual {p0}, Lc/t/m/g/o6;->h()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 143
    invoke-static {p2}, Lc/t/m/g/v6;->a(Ljava/lang/Object;)V

    .line 145
    :cond_4
    invoke-static {}, Lc/t/m/g/n5;->j()Lc/t/m/g/n5;

    move-result-object p1

    invoke-virtual {p1, p2}, Lc/t/m/g/n5;->a(Ljava/lang/Object;)V

    :catchall_0
    :cond_5
    :goto_1
    const/16 p1, 0x44e

    .line 147
    invoke-virtual {p0, p1}, Lc/t/m/g/o6;->a(I)V

    return-void

    .line 148
    :cond_6
    iget-object p1, p0, Lc/t/m/g/o6;->c:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p2

    or-int/2addr p2, v3

    invoke-virtual {p1, p2}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    return-void

    .line 149
    :cond_7
    iget-object p1, p0, Lc/t/m/g/o6;->c:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1, v2}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    return-void

    .line 150
    :cond_8
    iget-object p1, p0, Lc/t/m/g/o6;->c:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p2

    or-int/2addr p2, v1

    invoke-virtual {p1, p2}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    return-void
.end method

.method public a(J)V
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gez v2, :cond_0

    return-void

    .line 10
    :cond_0
    iput-wide p1, p0, Lc/t/m/g/o6;->l:J

    return-void
.end method

.method public final a(JLjava/lang/String;)V
    .locals 6

    const-string p1, "TxGpsProvider"

    const-string p2, "GPRMC:Lat:"

    if-eqz p3, :cond_4

    .line 63
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x5

    if-gt v0, v1, :cond_0

    goto/16 :goto_1

    .line 66
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 68
    const-string v0, ","

    invoke-virtual {p3, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-gtz v2, :cond_1

    const/4 v2, 0x0

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    .line 69
    invoke-virtual {p3, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    :goto_0
    if-eqz v2, :cond_4

    .line 72
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-le v3, v1, :cond_4

    const/4 v3, 0x3

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x52

    if-eq v4, v5, :cond_2

    goto/16 :goto_1

    :cond_2
    const-string v4, "$GPRMC"

    .line 77
    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    const-string v4, "$GNRMC"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    const-string v4, "$BDRMC"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    const-string v4, "$GLRMC"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 78
    :cond_3
    invoke-virtual {p3, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 79
    array-length v2, v0

    const/4 v4, 0x6

    if-lt v2, v4, :cond_4

    const/4 v2, 0x2

    aget-object v2, v0, v2

    const-string v4, "A"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 81
    :try_start_0
    iget-object v2, p0, Lc/t/m/g/o6;->g:Landroid/location/Location;

    aget-object v4, v0, v3

    invoke-virtual {p0, v4}, Lc/t/m/g/o6;->a(Ljava/lang/String;)D

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Landroid/location/Location;->setLatitude(D)V

    .line 82
    iget-object v2, p0, Lc/t/m/g/o6;->g:Landroid/location/Location;

    aget-object v4, v0, v1

    invoke-virtual {p0, v4}, Lc/t/m/g/o6;->a(Ljava/lang/String;)D

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Landroid/location/Location;->setLongitude(D)V

    .line 83
    iget-object v2, p0, Lc/t/m/g/o6;->g:Landroid/location/Location;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Landroid/location/Location;->setTime(J)V

    .line 84
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_4

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object p2, v0, v3

    invoke-virtual {p0, p2}, Lc/t/m/g/o6;->a(Ljava/lang/String;)D

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string p2, ",Lng"

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object p2, v0, v1

    invoke-virtual {p0, p2}, Lc/t/m/g/o6;->a(Ljava/lang/String;)D

    move-result-wide v0

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p2

    .line 86
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ">"

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3, p2}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_4
    :goto_1
    return-void
.end method

.method public a(Landroid/location/Location;I)V
    .locals 20

    move-object/from16 v0, p1

    move/from16 v1, p2

    .line 87
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    const/16 v3, 0x4b0

    const/4 v4, 0x6

    const/4 v6, 0x4

    const/4 v7, 0x3

    const-string v8, "gps"

    const/4 v9, 0x1

    const/4 v10, 0x2

    const/4 v11, 0x0

    if-eqz v2, :cond_1

    .line 89
    new-array v2, v10, [D

    .line 90
    invoke-static {v0, v2}, Lc/t/m/g/m8;->a(Landroid/location/Location;[D)Z

    .line 91
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v12

    aget-wide v13, v2, v11

    .line 92
    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v13

    aget-wide v14, v2, v9

    invoke-static {v14, v15}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-virtual {v0}, Landroid/location/Location;->getAltitude()D

    move-result-wide v14

    invoke-static {v14, v15}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v14

    invoke-virtual {v0}, Landroid/location/Location;->getAccuracy()F

    move-result v15

    invoke-static {v15}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v15

    .line 93
    invoke-virtual {v0}, Landroid/location/Location;->getBearing()F

    move-result v16

    invoke-static/range {v16 .. v16}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v16

    invoke-virtual {v0}, Landroid/location/Location;->getSpeed()F

    move-result v17

    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v17

    invoke-virtual {v0}, Landroid/location/Location;->getTime()J

    move-result-wide v18

    invoke-static/range {v18 .. v19}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v18

    const/16 v19, 0x5

    const/4 v5, 0x7

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v13, v5, v11

    aput-object v2, v5, v9

    aput-object v14, v5, v10

    aput-object v15, v5, v7

    aput-object v16, v5, v6

    aput-object v17, v5, v19

    aput-object v18, v5, v4

    const-string v2, ": %f,%f,%f,%f,%f,%f,%d"

    .line 94
    invoke-static {v12, v2, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    if-ne v1, v3, :cond_0

    move-object v5, v8

    goto :goto_0

    :cond_0
    const-string v5, "rtk"

    .line 98
    :goto_0
    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "$"

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v5, "TxGpsProvider"

    invoke-static {v5, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    const/16 v19, 0x5

    .line 101
    :goto_1
    invoke-virtual {v0}, Landroid/location/Location;->getProvider()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 103
    invoke-virtual {v0}, Landroid/location/Location;->getExtras()Landroid/os/Bundle;

    move-result-object v2

    const-string v5, "G"

    if-eqz v2, :cond_2

    .line 104
    invoke-virtual {v0}, Landroid/location/Location;->getExtras()Landroid/os/Bundle;

    move-result-object v2

    const-string v8, "SourceType"

    invoke-virtual {v2, v8, v11}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    and-int/lit16 v8, v2, 0x80

    const/16 v12, 0x80

    if-ne v8, v12, :cond_2

    .line 106
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SourceType:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_2
    if-ne v1, v3, :cond_3

    .line 112
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v2

    if-eqz v2, :cond_3

    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 113
    invoke-virtual {v0}, Landroid/location/Location;->getLatitude()D

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    invoke-virtual {v0}, Landroid/location/Location;->getLongitude()D

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v8

    invoke-virtual {v0}, Landroid/location/Location;->getAltitude()D

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v12

    invoke-virtual {v0}, Landroid/location/Location;->getAccuracy()F

    move-result v13

    invoke-static {v13}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v13

    .line 114
    invoke-virtual {v0}, Landroid/location/Location;->getBearing()F

    move-result v14

    invoke-static {v14}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v14

    invoke-virtual {v0}, Landroid/location/Location;->getSpeed()F

    move-result v15

    invoke-static {v15}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v15

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v3, v4, v11

    aput-object v8, v4, v9

    aput-object v12, v4, v10

    aput-object v13, v4, v7

    aput-object v14, v4, v6

    aput-object v15, v4, v19

    const-string v3, "l,%.6f,%.6f,%.1f,%.1f,%.1f,%.1f"

    .line 115
    invoke-static {v2, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    const/16 v2, 0x44d

    move-object/from16 v3, p0

    .line 119
    invoke-virtual {v3, v2, v0, v1}, Lc/t/m/g/o6;->a(ILandroid/location/Location;I)V

    return-void

    :cond_4
    move-object/from16 v3, p0

    return-void
.end method

.method public a(Landroid/os/Handler;Landroid/os/Handler;Landroid/os/Handler;Z)V
    .locals 6

    .line 11
    iget-boolean p2, p0, Lc/t/m/g/o6;->r:Z

    if-eqz p2, :cond_0

    move-object v5, p0

    goto/16 :goto_5

    .line 14
    :cond_0
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result p2

    if-eqz p2, :cond_1

    const-string p2, "G"

    const-string p3, "startUp"

    invoke-static {p2, p3}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const/4 p2, 0x1

    .line 15
    iput-boolean p2, p0, Lc/t/m/g/o6;->r:Z

    const-wide/16 p2, 0x0

    .line 16
    iput-wide p2, p0, Lc/t/m/g/o6;->i:J

    .line 17
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    iput-wide p2, p0, Lc/t/m/g/o6;->u:J

    if-nez p1, :cond_2

    const/4 p1, 0x0

    goto :goto_0

    .line 18
    :cond_2
    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p1

    .line 19
    :goto_0
    iget-object p2, p0, Lc/t/m/g/o6;->B:Lc/t/m/g/o6$a;

    if-eqz p2, :cond_3

    invoke-virtual {p2}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p2

    if-eq p2, p1, :cond_5

    :cond_3
    if-eqz p1, :cond_4

    .line 21
    new-instance p2, Lc/t/m/g/o6$a;

    invoke-direct {p2, p0, p1}, Lc/t/m/g/o6$a;-><init>(Lc/t/m/g/o6;Landroid/os/Looper;)V

    iput-object p2, p0, Lc/t/m/g/o6;->B:Lc/t/m/g/o6$a;

    goto :goto_1

    .line 23
    :cond_4
    new-instance p1, Lc/t/m/g/o6$a;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p0, p2}, Lc/t/m/g/o6$a;-><init>(Lc/t/m/g/o6;Landroid/os/Looper;)V

    iput-object p1, p0, Lc/t/m/g/o6;->B:Lc/t/m/g/o6$a;

    :cond_5
    :goto_1
    const-string p1, "TxGpsProvider"

    if-nez p4, :cond_9

    .line 27
    invoke-virtual {p0}, Lc/t/m/g/o6;->k()V

    .line 28
    invoke-virtual {p0}, Lc/t/m/g/o6;->h()Z

    move-result p2

    const-string p3, "enable_beidou_valid_time_ms"

    const-string p4, "enable_rtk"

    if-eqz p2, :cond_7

    iget-object p2, p0, Lc/t/m/g/o6;->G:Lc/t/m/g/v6;

    if-eqz p2, :cond_7

    iget-object p2, p0, Lc/t/m/g/o6;->b:Lc/t/m/g/w5;

    if-eqz p2, :cond_7

    invoke-virtual {p2}, Lc/t/m/g/w5;->q()Lc/t/m/g/p6$d;

    move-result-object p2

    sget-object v0, Lc/t/m/g/p6$d;->a:Lc/t/m/g/p6$d;

    if-ne p2, v0, :cond_7

    .line 29
    invoke-static {}, Lc/t/m/g/r0;->b()Lc/t/m/g/r0;

    move-result-object p2

    invoke-virtual {p2, p4}, Lc/t/m/g/r0;->b(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_7

    .line 30
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {}, Lc/t/m/g/r0;->b()Lc/t/m/g/r0;

    move-result-object p2

    invoke-virtual {p2, p3}, Lc/t/m/g/r0;->d(Ljava/lang/String;)J

    move-result-wide v2

    cmp-long p2, v0, v2

    if-gtz p2, :cond_7

    iget p2, p0, Lc/t/m/g/o6;->x:I

    const/16 v0, 0x1f

    if-eq p2, v0, :cond_6

    const/16 v0, 0x15

    if-eq p2, v0, :cond_6

    const/16 v0, 0x16

    if-eq p2, v0, :cond_6

    goto :goto_2

    .line 35
    :cond_6
    iget-object p2, p0, Lc/t/m/g/o6;->G:Lc/t/m/g/v6;

    invoke-virtual {p2, p0}, Lc/t/m/g/v6;->a(Lcom/tencent/tencentmap/lbssdk/officialservice/TxGposListener;)V

    .line 36
    iget-object p2, p0, Lc/t/m/g/o6;->G:Lc/t/m/g/v6;

    invoke-virtual {p2}, Lc/t/m/g/i3;->f()I

    .line 38
    :cond_7
    :goto_2
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result p2

    if-eqz p2, :cond_8

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "src:"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lc/t/m/g/o6;->x:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ",load:"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, Lc/t/m/g/o6;->y:Z

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ",auto:false,cc:"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 39
    invoke-static {}, Lc/t/m/g/r0;->b()Lc/t/m/g/r0;

    move-result-object v0

    invoke-virtual {v0, p4}, Lc/t/m/g/r0;->b(Ljava/lang/String;)Z

    move-result p4

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p4, ",validT:"

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 40
    invoke-static {}, Lc/t/m/g/r0;->b()Lc/t/m/g/r0;

    move-result-object p4

    invoke-virtual {p4, p3}, Lc/t/m/g/r0;->d(Ljava/lang/String;)J

    move-result-wide p3

    invoke-virtual {p2, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "RTK"

    .line 41
    invoke-static {p3, p2}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    const-string p2, "th_system_callback"

    .line 44
    invoke-static {p2}, Lc/t/m/g/l4;->c(Ljava/lang/String;)Landroid/os/HandlerThread;

    move-result-object p2

    .line 45
    new-instance p3, Landroid/os/Handler;

    invoke-virtual {p2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p3, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p3, p0, Lc/t/m/g/o6;->H:Landroid/os/Handler;

    const/16 p2, 0x453

    .line 46
    invoke-virtual {p0, p2}, Lc/t/m/g/o6;->a(I)V

    move-object v5, p0

    goto :goto_4

    .line 49
    :cond_9
    :try_start_0
    iget-object v0, p0, Lc/t/m/g/o6;->C:Landroid/location/LocationManager;

    const-string v1, "passive"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-wide/16 v2, 0x7d0

    const/high16 v4, 0x3f800000    # 1.0f

    move-object v5, p0

    :try_start_1
    invoke-virtual/range {v0 .. v5}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception v0

    goto :goto_3

    :catchall_1
    move-exception v0

    move-object v5, p0

    :goto_3
    move-object p2, v0

    .line 51
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p3

    if-eqz p3, :cond_a

    invoke-virtual {p2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 55
    :cond_a
    :goto_4
    invoke-virtual {p0}, Lc/t/m/g/o6;->g()Z

    move-result p2

    if-eqz p2, :cond_b

    .line 56
    iget-object p2, v5, Lc/t/m/g/o6;->c:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 p3, 0x4

    invoke-virtual {p2, p3}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 57
    invoke-virtual {p0}, Lc/t/m/g/o6;->j()V

    .line 59
    :cond_b
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p2

    if-eqz p2, :cond_c

    const-string p2, "startup: state=[start]"

    invoke-static {p1, p2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_c
    :goto_5
    return-void
.end method

.method public final a(Z)V
    .locals 3

    if-eqz p1, :cond_0

    const/4 p1, 0x3

    goto :goto_0

    :cond_0
    const/4 p1, 0x4

    .line 62
    :goto_0
    invoke-static {}, Lc/t/m/g/i2;->a()Lc/t/m/g/i2;

    move-result-object v0

    new-instance v1, Lc/t/m/g/l2;

    const/16 v2, 0x2ee2

    invoke-direct {v1, v2, p1}, Lc/t/m/g/l2;-><init>(II)V

    invoke-virtual {v0, v1}, Lc/t/m/g/i2;->a(Lc/t/m/g/j2;)V

    return-void
.end method

.method public final a(Landroid/location/Location;Landroid/location/Location;)Z
    .locals 7

    const/4 v0, 0x1

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-nez p2, :cond_1

    return v1

    :cond_1
    const-string v2, "isBaGun"

    .line 196
    invoke-static {v2}, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->getExtraDataForKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 197
    invoke-static {v2}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    return v1

    .line 201
    :cond_2
    iget-object v2, p0, Lc/t/m/g/o6;->p:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2

    const/4 v3, 0x3

    if-ge v2, v3, :cond_4

    .line 202
    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v2

    invoke-virtual {p2}, Landroid/location/Location;->getLongitude()D

    move-result-wide v4

    cmpl-double v6, v2, v4

    if-nez v6, :cond_4

    .line 203
    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v2

    invoke-virtual {p2}, Landroid/location/Location;->getLatitude()D

    move-result-wide v4

    cmpl-double v6, v2, v4

    if-nez v6, :cond_4

    .line 204
    invoke-virtual {p1}, Landroid/location/Location;->getAccuracy()F

    move-result v2

    invoke-virtual {p2}, Landroid/location/Location;->getAccuracy()F

    move-result v3

    cmpl-float v2, v2, v3

    if-nez v2, :cond_4

    .line 205
    invoke-virtual {p1}, Landroid/location/Location;->getSpeed()F

    move-result v2

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-nez v2, :cond_4

    .line 206
    invoke-virtual {p2}, Landroid/location/Location;->getSpeed()F

    move-result v2

    cmpl-float v2, v2, v3

    if-nez v2, :cond_4

    .line 207
    invoke-virtual {p1}, Landroid/location/Location;->getBearing()F

    move-result v2

    cmpl-float v2, v2, v3

    if-nez v2, :cond_4

    .line 208
    invoke-virtual {p2}, Landroid/location/Location;->getBearing()F

    move-result v2

    cmpl-float v2, v2, v3

    if-nez v2, :cond_4

    .line 209
    invoke-virtual {p1}, Landroid/location/Location;->getAltitude()D

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmpl-double p1, v2, v4

    if-nez p1, :cond_4

    .line 210
    invoke-virtual {p2}, Landroid/location/Location;->getAltitude()D

    move-result-wide p1

    cmpl-double v2, p1, v4

    if-nez v2, :cond_4

    .line 212
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_3

    const-string p1, "TxGpsProvider"

    const-string p2, "cur loc and last loc coordinate,speed,bearing,altitude is all same and =0,so filter current location"

    invoke-static {p1, p2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    return v0

    :cond_4
    return v1
.end method

.method public b()I
    .locals 1

    .line 67
    iget-object v0, p0, Lc/t/m/g/o6;->c:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    return v0
.end method

.method public b(I)V
    .locals 0

    .line 68
    iput p1, p0, Lc/t/m/g/o6;->x:I

    return-void
.end method

.method public final b(Landroid/location/Location;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 5
    iget-object v2, v0, Lc/t/m/g/o6;->p:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2

    const/4 v7, 0x1

    const/4 v3, 0x3

    if-ltz v2, :cond_0

    iget-object v2, v0, Lc/t/m/g/o6;->p:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2

    if-gt v2, v3, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    .line 7
    :cond_0
    iget-object v2, v0, Lc/t/m/g/o6;->p:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2

    const/4 v4, 0x4

    if-lt v2, v4, :cond_1

    iget-object v2, v0, Lc/t/m/g/o6;->p:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2

    const/4 v4, 0x6

    if-gt v2, v4, :cond_1

    const/4 v2, 0x2

    goto :goto_0

    :cond_1
    const/4 v2, 0x3

    :goto_0
    const-string v4, "isBaGun"

    .line 12
    invoke-static {v4}, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->getExtraDataForKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 13
    invoke-static {v4}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/4 v6, 0x3

    goto :goto_1

    :cond_2
    move v6, v2

    .line 18
    :goto_1
    sget-boolean v2, Lc/t/m/g/o6;->L:Z

    const-string v8, "TxGpsProvider"

    if-eqz v2, :cond_7

    invoke-virtual {v1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v4

    invoke-virtual {v1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v9

    invoke-static {v4, v5, v9, v10}, Lc/t/m/g/w3;->a(DD)Z

    move-result v2

    if-eqz v2, :cond_7

    const/4 v9, 0x0

    const/4 v2, 0x0

    :goto_2
    const-string v10, "deflected, "

    const-string v11, ","

    if-gt v2, v3, :cond_5

    .line 22
    iget-object v4, v0, Lc/t/m/g/o6;->K:[D

    const-wide/16 v12, 0x0

    aput-wide v12, v4, v9

    .line 23
    aput-wide v12, v4, v7

    .line 24
    invoke-static {v1, v4}, Lc/t/m/g/m8;->a(Landroid/location/Location;[D)Z

    .line 25
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v4

    if-eqz v4, :cond_3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lc/t/m/g/o6;->K:[D

    aget-wide v14, v5, v9

    invoke-virtual {v4, v14, v15}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lc/t/m/g/o6;->K:[D

    aget-wide v14, v5, v7

    invoke-virtual {v4, v14, v15}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v8, v4}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 26
    :cond_3
    iget-object v4, v0, Lc/t/m/g/o6;->K:[D

    aget-wide v14, v4, v9

    cmpl-double v5, v14, v12

    if-eqz v5, :cond_4

    aget-wide v14, v4, v7

    cmpl-double v4, v14, v12

    if-eqz v4, :cond_4

    goto :goto_3

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 30
    :cond_5
    :goto_3
    iget-object v2, v0, Lc/t/m/g/o6;->K:[D

    aget-wide v3, v2, v9

    aget-wide v12, v2, v7

    move-wide v2, v3

    move-wide v4, v12

    invoke-static/range {v1 .. v6}, Lc/t/m/g/o6;->a(Landroid/location/Location;DDI)V

    .line 31
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_6

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v0, Lc/t/m/g/o6;->K:[D

    aget-wide v3, v2, v9

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lc/t/m/g/o6;->K:[D

    aget-wide v3, v2, v7

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v8, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 32
    :cond_6
    sput-object p1, Lc/t/m/g/o6;->N:Landroid/location/Location;

    .line 33
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_8

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "gpsCache_02:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lc/t/m/g/o6;->N:Landroid/location/Location;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v8, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    .line 35
    :cond_7
    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v2

    invoke-virtual/range {p1 .. p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v4

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v6}, Lc/t/m/g/o6;->a(Landroid/location/Location;DDI)V

    .line 36
    sput-object p1, Lc/t/m/g/o6;->M:Landroid/location/Location;

    .line 37
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_8

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "gpsCache_84:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lc/t/m/g/o6;->M:Landroid/location/Location;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v8, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    :cond_8
    :goto_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lc/t/m/g/o6;->i:J

    .line 46
    new-instance v1, Lc/t/m/g/f7;

    invoke-virtual {v0}, Lc/t/m/g/o6;->c()J

    move-result-wide v3

    .line 47
    invoke-virtual {v0}, Lc/t/m/g/o6;->e()I

    move-result v5

    invoke-virtual {v0}, Lc/t/m/g/o6;->d()I

    move-result v6

    invoke-virtual {v0}, Lc/t/m/g/o6;->b()I

    move-result v7

    sget-object v8, Lc/t/m/g/f7$a;->b:Lc/t/m/g/f7$a;

    move-object/from16 v2, p1

    invoke-direct/range {v1 .. v8}, Lc/t/m/g/f7;-><init>(Landroid/location/Location;JIIILc/t/m/g/f7$a;)V

    .line 48
    invoke-static {}, Lc/t/m/g/i2;->a()Lc/t/m/g/i2;

    move-result-object v2

    invoke-virtual {v2, v1}, Lc/t/m/g/i2;->a(Lc/t/m/g/j2;)V

    return-void
.end method

.method public b(Z)V
    .locals 0

    .line 69
    iput-boolean p1, p0, Lc/t/m/g/o6;->y:Z

    return-void
.end method

.method public c()J
    .locals 2

    .line 6
    iget-wide v0, p0, Lc/t/m/g/o6;->i:J

    return-wide v0
.end method

.method public c(Z)V
    .locals 0

    .line 5
    sput-boolean p1, Lc/t/m/g/o6;->L:Z

    return-void
.end method

.method public d()I
    .locals 1

    .line 40
    iget-object v0, p0, Lc/t/m/g/o6;->p:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    return v0
.end method

.method public final d(Z)V
    .locals 4

    const-string v0, "TxGpsProvider"

    .line 4
    iget-boolean v1, p0, Lc/t/m/g/o6;->r:Z

    if-nez v1, :cond_0

    goto/16 :goto_1

    .line 7
    :cond_0
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "G"

    const-string v2, "shutdown"

    invoke-static {v1, v2}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const/16 v1, 0x454

    .line 8
    invoke-virtual {p0, v1}, Lc/t/m/g/o6;->a(I)V

    const/4 v1, 0x0

    .line 9
    iput-boolean v1, p0, Lc/t/m/g/o6;->r:Z

    .line 10
    iget-object v2, p0, Lc/t/m/g/o6;->c:Ljava/util/concurrent/atomic/AtomicInteger;

    const/16 v3, 0x400

    invoke-virtual {v2, v3}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 11
    iput-boolean v1, p0, Lc/t/m/g/o6;->m:Z

    .line 12
    iput-boolean v1, p0, Lc/t/m/g/o6;->n:Z

    .line 13
    iget-object v2, p0, Lc/t/m/g/o6;->o:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 14
    iget-object v2, p0, Lc/t/m/g/o6;->p:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 15
    iget-object v2, p0, Lc/t/m/g/o6;->q:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    const-wide/16 v2, -0x1

    .line 16
    iput-wide v2, p0, Lc/t/m/g/o6;->A:J

    .line 17
    sput-boolean v1, Lc/t/m/g/o6;->L:Z

    .line 18
    iget-object v1, p0, Lc/t/m/g/o6;->K:[D

    const-wide/16 v2, 0x0

    invoke-static {v1, v2, v3}, Ljava/util/Arrays;->fill([DD)V

    .line 19
    invoke-virtual {p0}, Lc/t/m/g/o6;->l()V

    const/4 v1, 0x0

    .line 20
    iput-object v1, p0, Lc/t/m/g/o6;->B:Lc/t/m/g/o6$a;

    .line 22
    iput-object v1, p0, Lc/t/m/g/o6;->D:Landroid/location/Location;

    .line 24
    :try_start_0
    iget-object v2, p0, Lc/t/m/g/o6;->E:Lc/t/m/g/v0;

    invoke-virtual {v2}, Lc/t/m/g/i3;->e()V

    .line 25
    iput-object v1, p0, Lc/t/m/g/o6;->F:Lc/t/m/g/o6$b;

    .line 26
    invoke-static {}, Lc/t/m/g/n5;->j()Lc/t/m/g/n5;

    move-result-object v2

    invoke-virtual {v2, v1}, Lc/t/m/g/n5;->a(Landroid/location/Location;)V

    .line 27
    invoke-static {}, Lc/t/m/g/n5;->j()Lc/t/m/g/n5;

    move-result-object v2

    invoke-virtual {v2}, Lc/t/m/g/k3;->c()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 29
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v3, ""

    invoke-static {v0, v3, v2}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    if-eqz p1, :cond_3

    .line 31
    invoke-virtual {p0}, Lc/t/m/g/o6;->h()Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lc/t/m/g/o6;->G:Lc/t/m/g/v6;

    if-eqz p1, :cond_3

    .line 32
    invoke-virtual {p1}, Lc/t/m/g/i3;->e()V

    .line 34
    :cond_3
    iget-object p1, p0, Lc/t/m/g/o6;->H:Landroid/os/Handler;

    if-eqz p1, :cond_4

    const-string p1, "th_system_callback"

    const-wide/16 v2, 0x64

    .line 35
    invoke-static {p1, v2, v3}, Lc/t/m/g/l4;->a(Ljava/lang/String;J)V

    .line 36
    iput-object v1, p0, Lc/t/m/g/o6;->H:Landroid/os/Handler;

    .line 38
    :cond_4
    iget-object p1, p0, Lc/t/m/g/o6;->I:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 39
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_5

    const-string p1, "shutdown: state=[shutdown]"

    invoke-static {v0, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    :goto_1
    return-void
.end method

.method public e()I
    .locals 1

    .line 3
    iget-object v0, p0, Lc/t/m/g/o6;->o:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    return v0
.end method

.method public f()Z
    .locals 5

    .line 3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lc/t/m/g/o6;->i:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x4e20

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public g()Z
    .locals 2

    .line 3
    iget-object v0, p0, Lc/t/m/g/o6;->a:Lc/t/m/g/v5;

    invoke-virtual {v0}, Lc/t/m/g/v5;->e()Landroid/location/LocationManager;

    move-result-object v0

    :try_start_0
    const-string v1, "gps"

    .line 5
    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    const/4 v0, 0x0

    return v0
.end method

.method public h()Z
    .locals 1

    .line 2
    iget-boolean v0, p0, Lc/t/m/g/o6;->y:Z

    return v0
.end method

.method public final i()Z
    .locals 5

    .line 2
    iget-object v0, p0, Lc/t/m/g/o6;->o:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    .line 3
    iget-object v1, p0, Lc/t/m/g/o6;->p:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    const/4 v2, 0x1

    if-lez v0, :cond_0

    .line 5
    iput-boolean v2, p0, Lc/t/m/g/o6;->n:Z

    :cond_0
    if-lez v1, :cond_1

    .line 8
    iput-boolean v2, p0, Lc/t/m/g/o6;->m:Z

    .line 11
    :cond_1
    iget-boolean v3, p0, Lc/t/m/g/o6;->n:Z

    const/4 v4, 0x0

    if-eqz v3, :cond_2

    const/4 v3, 0x2

    if-gt v0, v3, :cond_2

    return v4

    .line 16
    :cond_2
    iget-boolean v0, p0, Lc/t/m/g/o6;->m:Z

    if-eqz v0, :cond_4

    const/4 v0, 0x3

    if-ge v1, v0, :cond_3

    if-nez v1, :cond_5

    :cond_3
    return v2

    :cond_4
    if-nez v1, :cond_5

    return v2

    :cond_5
    return v4
.end method

.method public final j()V
    .locals 4

    .line 2
    iget-object v0, p0, Lc/t/m/g/o6;->c:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    .line 4
    :cond_0
    iget-object v0, p0, Lc/t/m/g/o6;->c:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    .line 10
    :goto_0
    invoke-static {}, Lc/t/m/g/i2;->a()Lc/t/m/g/i2;

    move-result-object v1

    new-instance v2, Lc/t/m/g/l2;

    const/16 v3, 0x2ee2

    invoke-direct {v2, v3, v0}, Lc/t/m/g/l2;-><init>(II)V

    invoke-virtual {v1, v2}, Lc/t/m/g/i2;->a(Lc/t/m/g/j2;)V

    return-void
.end method

.method public final k()V
    .locals 10

    .line 2
    const-string v7, "G"

    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v1, 0x18

    const-string v8, "]"

    const-string v9, "request in thread["

    if-lt v0, v1, :cond_0

    .line 3
    :try_start_1
    iget-object v0, p0, Lc/t/m/g/o6;->C:Landroid/location/LocationManager;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v1, "gps"

    :try_start_2
    iget-wide v2, p0, Lc/t/m/g/o6;->l:J

    .line 4
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v6

    const/4 v4, 0x0

    move-object v5, p0

    .line 5
    invoke-virtual/range {v0 .. v6}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;Landroid/os/Looper;)V

    .line 7
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 9
    :cond_0
    iget-object v0, p0, Lc/t/m/g/o6;->C:Landroid/location/LocationManager;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const-string v1, "gps"

    :try_start_3
    iget-wide v2, p0, Lc/t/m/g/o6;->l:J

    .line 10
    iget-object v4, p0, Lc/t/m/g/o6;->B:Lc/t/m/g/o6$a;

    if-nez v4, :cond_1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    :goto_0
    move-object v6, v4

    goto :goto_1

    :cond_1
    invoke-virtual {v4}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v4

    goto :goto_0

    :goto_1
    const/4 v4, 0x0

    move-object v5, p0

    .line 11
    invoke-virtual/range {v0 .. v6}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;Landroid/os/Looper;)V

    .line 13
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const/4 v1, 0x1

    .line 16
    sput-boolean v1, Lc/t/m/g/a8;->a:Z

    .line 17
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "request failed."

    invoke-static {v7, v1}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 19
    :cond_2
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "TxGpsProvider"

    const-string v2, "startup: can not add location listener"

    invoke-static {v1, v2, v0}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_3
    return-void
.end method

.method public final l()V
    .locals 3

    const-string v0, "G"

    .line 2
    iget-object v1, p0, Lc/t/m/g/o6;->a:Lc/t/m/g/v5;

    invoke-virtual {v1}, Lc/t/m/g/v5;->e()Landroid/location/LocationManager;

    move-result-object v1

    .line 4
    :try_start_0
    iget-object v2, p0, Lc/t/m/g/o6;->t:Lc/t/m/g/o6;

    invoke-virtual {v1, v2}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V

    .line 5
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "removeUpdate"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    nop

    .line 7
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "removeUpdate err"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public final m()V
    .locals 13

    const-string v0, ", usedSate: "

    const-string v1, "viewSate: "

    const-string v2, "TxGpsProvider"

    .line 2
    iget-object v3, p0, Lc/t/m/g/o6;->q:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    const/4 v3, 0x0

    .line 4
    :try_start_0
    invoke-static {}, Lc/t/m/g/b;->a()Lc/t/m/g/b;

    move-result-object v4

    .line 5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 6
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x18

    if-lt v7, v8, :cond_4

    .line 7
    iget-object v7, p0, Lc/t/m/g/o6;->e:Ljava/lang/Object;

    invoke-static {v7}, Landroidx/core/graphics/ColorKt$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/Object;)Landroid/location/GnssStatus;

    move-result-object v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    if-eqz v7, :cond_2

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 10
    :goto_0
    :try_start_1
    invoke-static {v7}, Landroidx/core/graphics/ColorKt$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/location/GnssStatus;)I

    move-result v10
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-ge v3, v10, :cond_1

    .line 12
    :try_start_2
    iget-object v10, p0, Lc/t/m/g/o6;->q:Ljava/util/ArrayList;

    invoke-static {v7, v3}, Landroidx/core/graphics/ColorKt$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssStatus;I)F

    move-result v11

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    .line 14
    invoke-static {v7, v3}, Landroidx/core/graphics/ColorKt$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssStatus;I)Z

    move-result v10
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v10, :cond_0

    add-int/lit8 v9, v9, 0x1

    :catchall_0
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    move v3, v8

    goto :goto_1

    :catchall_1
    move-exception v3

    goto/16 :goto_5

    :cond_2
    const/4 v9, 0x0

    :goto_1
    const/4 v8, 0x2

    if-eqz v4, :cond_3

    .line 23
    :try_start_3
    invoke-virtual {v4, v8, v5, v6, v7}, Lc/t/m/g/b;->a(IJLjava/lang/Object;)V

    .line 24
    :cond_3
    invoke-static {}, Lc/t/m/g/t5;->j()Lc/t/m/g/t5;

    move-result-object v4

    invoke-virtual {v4, v8, v5, v6, v7}, Lc/t/m/g/t5;->a(IJLjava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_4

    .line 26
    :cond_4
    :try_start_4
    iget-object v7, p0, Lc/t/m/g/o6;->d:Landroid/location/GpsStatus;

    if-nez v7, :cond_5

    const/4 v8, 0x0

    goto :goto_2

    .line 27
    :cond_5
    invoke-virtual {v7}, Landroid/location/GpsStatus;->getSatellites()Ljava/lang/Iterable;

    move-result-object v8

    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    :goto_2
    const/4 v9, 0x0

    if-eqz v8, :cond_7

    .line 29
    :cond_6
    :goto_3
    :try_start_5
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_7

    .line 30
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/location/GpsSatellite;

    add-int/lit8 v3, v3, 0x1

    .line 32
    iget-object v11, p0, Lc/t/m/g/o6;->q:Ljava/util/ArrayList;

    invoke-virtual {v10}, Landroid/location/GpsSatellite;->getSnr()F

    move-result v12

    invoke-static {v12}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 33
    invoke-virtual {v10}, Landroid/location/GpsSatellite;->usedInFix()Z

    move-result v10

    if-eqz v10, :cond_6

    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    :catchall_2
    move-exception v4

    move v8, v3

    move-object v3, v4

    goto :goto_5

    :cond_7
    const/4 v8, 0x1

    if-eqz v4, :cond_8

    .line 39
    invoke-virtual {v4, v8, v5, v6, v7}, Lc/t/m/g/b;->a(IJLjava/lang/Object;)V

    .line 40
    :cond_8
    invoke-static {}, Lc/t/m/g/t5;->j()Lc/t/m/g/t5;

    move-result-object v4

    invoke-virtual {v4, v8, v5, v6, v7}, Lc/t/m/g/t5;->a(IJLjava/lang/Object;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 45
    :goto_4
    iget-object v4, p0, Lc/t/m/g/o6;->o:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v4, v3}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 46
    iget-object v4, p0, Lc/t/m/g/o6;->p:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v4, v9}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 47
    invoke-static {}, Lc/t/m/g/p5;->j()Lc/t/m/g/p5;

    move-result-object v4

    invoke-virtual {v4, v3, v9}, Lc/t/m/g/p5;->a(II)V

    .line 48
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v4

    if-eqz v4, :cond_a

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6

    :catchall_3
    move-exception v4

    move-object v3, v4

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 49
    :goto_5
    :try_start_6
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v4

    if-eqz v4, :cond_9

    const-string v4, "update sate error."

    invoke-static {v2, v4, v3}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 51
    :cond_9
    iget-object v3, p0, Lc/t/m/g/o6;->o:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v3, v8}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 52
    iget-object v3, p0, Lc/t/m/g/o6;->p:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v3, v9}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 53
    invoke-static {}, Lc/t/m/g/p5;->j()Lc/t/m/g/p5;

    move-result-object v3

    invoke-virtual {v3, v8, v9}, Lc/t/m/g/p5;->a(II)V

    .line 54
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v3

    if-eqz v3, :cond_a

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_a
    :goto_6
    return-void

    :catchall_4
    move-exception v3

    .line 55
    iget-object v4, p0, Lc/t/m/g/o6;->o:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v4, v8}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 56
    iget-object v4, p0, Lc/t/m/g/o6;->p:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v4, v9}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 57
    invoke-static {}, Lc/t/m/g/p5;->j()Lc/t/m/g/p5;

    move-result-object v4

    invoke-virtual {v4, v8, v9}, Lc/t/m/g/p5;->a(II)V

    .line 58
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v4

    if-eqz v4, :cond_b

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 59
    :cond_b
    throw v3
.end method

.method public onLocationChanged(Landroid/location/Location;)V
    .locals 6

    const-string v0, ","

    const-string v1, "onLocationChanged: "

    const-string v2, "TxGpsProvider"

    if-nez p1, :cond_0

    .line 1
    :try_start_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "location is null."

    invoke-static {v2, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 4
    :cond_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v3

    if-eqz v3, :cond_1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v1, "yyyy-MM-dd kk:mm:ss"

    :try_start_1
    invoke-virtual {p1}, Landroid/location/Location;->getTime()J

    move-result-wide v4

    invoke-static {v1, v4, v5}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5
    invoke-virtual {p1}, Landroid/location/Location;->getElapsedRealtimeNanos()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6
    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/location/Location;->getBearing()F

    move-result v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/location/Location;->getSpeed()F

    move-result v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/location/Location;->getAltitude()D

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7
    invoke-virtual {p1}, Landroid/location/Location;->getAccuracy()F

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 8
    invoke-static {v2, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const/16 v0, 0x4b0

    .line 12
    invoke-virtual {p0, p1, v0}, Lc/t/m/g/o6;->a(Landroid/location/Location;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_2
    return-void
.end method

.method public onProviderDisabled(Ljava/lang/String;)V
    .locals 1

    const-string v0, "gps"

    .line 1
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0x450

    .line 2
    invoke-virtual {p0, p1}, Lc/t/m/g/o6;->a(I)V

    :cond_0
    return-void
.end method

.method public onProviderEnabled(Ljava/lang/String;)V
    .locals 1

    const-string v0, "gps"

    .line 1
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0x44f

    .line 2
    invoke-virtual {p0, p1}, Lc/t/m/g/o6;->a(I)V

    :cond_0
    return-void
.end method

.method public onStatusChanged(Ljava/lang/String;ILandroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onTxGposLocation([I[DLjava/lang/String;)V
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 1
    array-length v3, v1

    const-string v4, "TxGpsProvider"

    const/4 v5, 0x1

    if-lt v3, v5, :cond_9

    array-length v3, v2

    const/4 v6, 0x7

    if-ge v3, v6, :cond_0

    goto/16 :goto_3

    :cond_0
    const/4 v3, 0x0

    .line 5
    aget v7, v1, v3

    if-lez v7, :cond_8

    .line 6
    new-instance v4, Landroid/location/Location;

    const-string v7, "gps"

    invoke-direct {v4, v7}, Landroid/location/Location;-><init>(Ljava/lang/String;)V

    .line 7
    aget-wide v7, v2, v3

    invoke-virtual {v4, v7, v8}, Landroid/location/Location;->setLatitude(D)V

    .line 8
    aget-wide v7, v2, v5

    invoke-virtual {v4, v7, v8}, Landroid/location/Location;->setLongitude(D)V

    const/4 v7, 0x2

    .line 9
    aget-wide v8, v2, v7

    invoke-virtual {v4, v8, v9}, Landroid/location/Location;->setAltitude(D)V

    const/4 v8, 0x3

    .line 10
    aget-wide v9, v2, v8

    double-to-float v9, v9

    invoke-virtual {v4, v9}, Landroid/location/Location;->setAccuracy(F)V

    const/4 v9, 0x4

    .line 11
    aget-wide v10, v2, v9

    double-to-float v10, v10

    invoke-virtual {v4, v10}, Landroid/location/Location;->setBearing(F)V

    const/4 v10, 0x5

    .line 12
    aget-wide v11, v2, v10

    double-to-float v11, v11

    invoke-virtual {v4, v11}, Landroid/location/Location;->setSpeed(F)V

    const/4 v11, 0x6

    .line 13
    aget-wide v12, v2, v11

    double-to-long v12, v12

    invoke-virtual {v4, v12, v13}, Landroid/location/Location;->setTime(J)V

    .line 15
    iget v2, v0, Lc/t/m/g/o6;->x:I

    const/16 v12, 0x15

    if-eq v2, v12, :cond_4

    const/16 v12, 0x16

    if-ne v2, v12, :cond_1

    goto :goto_0

    :cond_1
    const/16 v12, 0x1f

    const-string v13, "single"

    if-eq v2, v12, :cond_2

    goto :goto_1

    .line 18
    :cond_2
    aget v2, v1, v3

    if-eq v2, v7, :cond_3

    if-eq v2, v9, :cond_3

    if-ne v2, v10, :cond_5

    :cond_3
    const-string v13, "rtk"

    goto :goto_1

    :cond_4
    :goto_0
    const-string v13, "beidou"

    .line 24
    :cond_5
    :goto_1
    invoke-virtual {v4}, Landroid/location/Location;->getExtras()Landroid/os/Bundle;

    move-result-object v2

    if-nez v2, :cond_6

    .line 26
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    :cond_6
    const-string v12, "gnss_source"

    .line 28
    invoke-virtual {v2, v12, v13}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 29
    aget v12, v1, v3

    invoke-static {v12}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v12

    const-string v14, "rtk_stat"

    invoke-virtual {v2, v14, v12}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v12, "gga"

    move-object/from16 v14, p3

    .line 30
    invoke-virtual {v2, v12, v14}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 31
    invoke-virtual {v4, v2}, Landroid/location/Location;->setExtras(Landroid/os/Bundle;)V

    .line 32
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v2

    if-eqz v2, :cond_7

    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 33
    invoke-virtual {v4}, Landroid/location/Location;->getTime()J

    move-result-wide v14

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-virtual {v4}, Landroid/location/Location;->getLongitude()D

    move-result-wide v14

    invoke-static {v14, v15}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v14

    invoke-virtual {v4}, Landroid/location/Location;->getLatitude()D

    move-result-wide v15

    invoke-static/range {v15 .. v16}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v15

    invoke-virtual {v4}, Landroid/location/Location;->getAltitude()D

    move-result-wide v16

    invoke-static/range {v16 .. v17}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v16

    invoke-virtual {v4}, Landroid/location/Location;->getAccuracy()F

    move-result v17

    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v17

    invoke-virtual {v4}, Landroid/location/Location;->getBearing()F

    move-result v18

    invoke-static/range {v18 .. v18}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v18

    invoke-virtual {v4}, Landroid/location/Location;->getSpeed()F

    move-result v19

    invoke-static/range {v19 .. v19}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v19

    aget v20, v1, v3

    .line 34
    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    const/16 v21, 0x0

    iget v3, v0, Lc/t/m/g/o6;->x:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v22, 0x1

    const/16 v5, 0xa

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v12, v5, v21

    aput-object v14, v5, v22

    aput-object v15, v5, v7

    aput-object v16, v5, v8

    aput-object v17, v5, v9

    aput-object v18, v5, v10

    aput-object v19, v5, v11

    aput-object v20, v5, v6

    const/16 v6, 0x8

    aput-object v13, v5, v6

    const/16 v6, 0x9

    aput-object v3, v5, v6

    const-string v3, "callback:%d,%.7f,%.7f,%.2f,%.2f,%.2f,%.2f,%d,%s,%d"

    .line 35
    invoke-static {v2, v3, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "RTK"

    invoke-static {v3, v2}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_7
    const/16 v21, 0x0

    .line 38
    :goto_2
    invoke-static {}, Lc/t/m/g/t5;->j()Lc/t/m/g/t5;

    move-result-object v2

    aget v1, v1, v21

    invoke-virtual {v2, v4, v1}, Lc/t/m/g/t5;->a(Landroid/location/Location;I)V

    const/16 v1, 0x4b1

    .line 39
    invoke-virtual {v0, v4, v1}, Lc/t/m/g/o6;->a(Landroid/location/Location;I)V

    return-void

    .line 41
    :cond_8
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_a

    const-string v1, "rtk SOLQ_NONE"

    invoke-static {v4, v1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 42
    :cond_9
    :goto_3
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_a

    const-string v1, "onTxGposLocation length error!"

    invoke-static {v4, v1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_a
    return-void
.end method

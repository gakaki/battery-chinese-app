.class public Lcom/amap/api/col/s/eg;
.super Ljava/lang/Object;
.source "StatisticsManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/s/eg$a;
    }
.end annotation


# static fields
.field static a:Z = false

.field static b:I = 0x14

.field private static c:I = 0x14

.field private static d:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/amap/api/col/s/eb;",
            ">;"
        }
    .end annotation
.end field

.field private static e:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a()Ljava/lang/ref/WeakReference;
    .locals 1

    .line 51
    sget-object v0, Lcom/amap/api/col/s/eg;->d:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method public static a(Landroid/content/Context;)V
    .locals 3

    .line 287
    invoke-static {}, Lcom/amap/api/col/s/ex;->a()Lcom/amap/api/col/s/ex;

    move-result-object v0

    new-instance v1, Lcom/amap/api/col/s/eg$a;

    sget v2, Lcom/amap/api/col/s/eg$a;->c:I

    invoke-direct {v1, p0, v2}, Lcom/amap/api/col/s/eg$a;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v0, v1}, Lcom/amap/api/col/s/ex;->b(Lcom/amap/api/col/s/ey;)V

    return-void
.end method

.method static synthetic a(Landroid/content/Context;[B)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1264
    sget-object v0, Lcom/amap/api/col/s/eg;->d:Ljava/lang/ref/WeakReference;

    invoke-static {v0}, Lcom/amap/api/col/s/eh;->a(Ljava/lang/ref/WeakReference;)Lcom/amap/api/col/s/eb;

    move-result-object v0

    .line 1265
    sget-object v3, Lcom/amap/api/col/s/dd;->h:Ljava/lang/String;

    const/16 v4, 0x3e8

    const v5, 0x4b000

    const-string v6, "2"

    move-object v1, p0

    move-object v2, v0

    invoke-static/range {v1 .. v6}, Lcom/amap/api/col/s/eh;->a(Landroid/content/Context;Lcom/amap/api/col/s/eb;Ljava/lang/String;IILjava/lang/String;)V

    .line 1267
    iget-object p0, v0, Lcom/amap/api/col/s/eb;->e:Lcom/amap/api/col/s/dm;

    if-nez p0, :cond_0

    .line 1268
    new-instance p0, Lcom/amap/api/col/s/dj;

    invoke-direct {p0}, Lcom/amap/api/col/s/dj;-><init>()V

    iput-object p0, v0, Lcom/amap/api/col/s/eb;->e:Lcom/amap/api/col/s/dm;

    .line 1270
    :cond_0
    new-instance p0, Ljava/util/Random;

    invoke-direct {p0}, Ljava/util/Random;-><init>()V

    .line 1271
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v2, 0x64

    invoke-virtual {p0, v2}, Ljava/util/Random;->nextInt(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1274
    :try_start_0
    invoke-static {p0, p1, v0}, Lcom/amap/api/col/s/ec;->a(Ljava/lang/String;[BLcom/amap/api/col/s/eb;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    const-string p1, "stm"

    const-string v0, "wts"

    .line 1277
    invoke-static {p0, p1, v0}, Lcom/amap/api/col/s/df;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static declared-synchronized a(Lcom/amap/api/col/s/ef;Landroid/content/Context;)V
    .locals 4

    const-class v0, Lcom/amap/api/col/s/eg;

    monitor-enter v0

    .line 229
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/s/ex;->a()Lcom/amap/api/col/s/ex;

    move-result-object v1

    new-instance v2, Lcom/amap/api/col/s/eg$a;

    sget v3, Lcom/amap/api/col/s/eg$a;->a:I

    invoke-direct {v2, p1, v3, p0}, Lcom/amap/api/col/s/eg$a;-><init>(Landroid/content/Context;ILcom/amap/api/col/s/ef;)V

    invoke-virtual {v1, v2}, Lcom/amap/api/col/s/ex;->b(Lcom/amap/api/col/s/ey;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 230
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized a(Ljava/util/List;Landroid/content/Context;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/col/s/ef;",
            ">;",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    const-class v0, Lcom/amap/api/col/s/eg;

    monitor-enter v0

    if-eqz p0, :cond_1

    .line 234
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 237
    :cond_0
    invoke-static {}, Lcom/amap/api/col/s/ex;->a()Lcom/amap/api/col/s/ex;

    move-result-object v1

    new-instance v2, Lcom/amap/api/col/s/eg$a;

    sget v3, Lcom/amap/api/col/s/eg$a;->b:I

    invoke-direct {v2, p1, v3, p0}, Lcom/amap/api/col/s/eg$a;-><init>(Landroid/content/Context;ILjava/util/List;)V

    invoke-virtual {v1, v2}, Lcom/amap/api/col/s/ex;->b(Lcom/amap/api/col/s/ey;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 239
    monitor-exit v0

    return-void

    .line 241
    :catchall_0
    monitor-exit v0

    return-void

    .line 235
    :cond_1
    :goto_0
    monitor-exit v0

    return-void
.end method

.method static synthetic b()I
    .locals 1

    .line 51
    sget v0, Lcom/amap/api/col/s/eg;->c:I

    return v0
.end method

.method static synthetic c()I
    .locals 1

    .line 51
    sget v0, Lcom/amap/api/col/s/eg;->e:I

    return v0
.end method

.class public final Lcom/amap/api/col/s/bn;
.super Ljava/lang/Object;
.source "NearbySearchCore.java"

# interfaces
.implements Lcom/amap/api/services/interfaces/INearbySearch;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/s/bn$a;
    }
.end annotation


# static fields
.field private static e:J


# instance fields
.field private a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/services/nearby/NearbySearch$NearbyListener;",
            ">;"
        }
    .end annotation
.end field

.field private b:Ljava/lang/String;

.field private c:Landroid/content/Context;

.field private d:Lcom/amap/api/col/s/y;

.field private f:Ljava/util/concurrent/ExecutorService;

.field private g:Lcom/amap/api/services/core/LatLonPoint;

.field private h:Ljava/lang/String;

.field private i:Z

.field private j:Ljava/util/Timer;

.field private k:Lcom/amap/api/services/nearby/UploadInfoCallback;

.field private l:Ljava/util/TimerTask;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/s/bn;->a:Ljava/util/List;

    const/4 v0, 0x0

    .line 79
    iput-object v0, p0, Lcom/amap/api/col/s/bn;->g:Lcom/amap/api/services/core/LatLonPoint;

    .line 81
    iput-object v0, p0, Lcom/amap/api/col/s/bn;->h:Ljava/lang/String;

    const/4 v0, 0x0

    .line 83
    iput-boolean v0, p0, Lcom/amap/api/col/s/bn;->i:Z

    .line 85
    new-instance v1, Ljava/util/Timer;

    invoke-direct {v1}, Ljava/util/Timer;-><init>()V

    iput-object v1, p0, Lcom/amap/api/col/s/bn;->j:Ljava/util/Timer;

    .line 99
    invoke-static {v0}, Lcom/amap/api/col/s/m;->a(Z)Lcom/amap/api/col/s/ch;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/amap/api/col/s/cf;->a(Landroid/content/Context;Lcom/amap/api/col/s/ch;)Lcom/amap/api/col/s/cg;

    move-result-object v0

    .line 100
    iget-object v1, v0, Lcom/amap/api/col/s/cg;->a:Lcom/amap/api/col/s/cf$c;

    sget-object v2, Lcom/amap/api/col/s/cf$c;->a:Lcom/amap/api/col/s/cf$c;

    if-ne v1, v2, :cond_0

    .line 104
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/s/bn;->c:Landroid/content/Context;

    .line 105
    invoke-static {}, Lcom/amap/api/col/s/y;->a()Lcom/amap/api/col/s/y;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/s/bn;->d:Lcom/amap/api/col/s/y;

    return-void

    .line 101
    :cond_0
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    iget-object v1, v0, Lcom/amap/api/col/s/cg;->b:Ljava/lang/String;

    const/4 v2, 0x1

    iget-object v3, v0, Lcom/amap/api/col/s/cg;->b:Ljava/lang/String;

    iget-object v0, v0, Lcom/amap/api/col/s/cg;->a:Lcom/amap/api/col/s/cf$c;

    invoke-virtual {v0}, Lcom/amap/api/col/s/cf$c;->a()I

    move-result v0

    invoke-direct {p1, v1, v2, v3, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;ILjava/lang/String;I)V

    throw p1
.end method

.method private a()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 168
    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/s/bn;->i:Z

    if-nez v0, :cond_1

    .line 171
    iget-object v0, p0, Lcom/amap/api/col/s/bn;->b:Ljava/lang/String;

    invoke-static {v0}, Lcom/amap/api/col/s/bn;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 174
    iget-object v0, p0, Lcom/amap/api/col/s/bn;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/s/w;->a(Landroid/content/Context;)Lcom/amap/api/col/s/w;

    .line 175
    new-instance v0, Lcom/amap/api/col/s/z;

    iget-object v1, p0, Lcom/amap/api/col/s/bn;->c:Landroid/content/Context;

    iget-object v2, p0, Lcom/amap/api/col/s/bn;->b:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Lcom/amap/api/col/s/z;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 177
    invoke-virtual {v0}, Lcom/amap/api/col/s/z;->c()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 178
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    .line 172
    :cond_0
    new-instance v0, Lcom/amap/api/services/core/AMapException;

    const-string v1, "USERID\u975e\u6cd5"

    invoke-direct {v0, v1}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 169
    :cond_1
    new-instance v0, Lcom/amap/api/services/core/AMapException;

    const-string v1, "\u5df2\u5f00\u542f\u81ea\u52a8\u4e0a\u4f20"

    invoke-direct {v0, v1}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 182
    :catchall_0
    new-instance v0, Lcom/amap/api/services/core/AMapException;

    const-string v1, "\u672a\u77e5\u9519\u8bef"

    invoke-direct {v0, v1}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_0
    move-exception v0

    .line 180
    throw v0
.end method

.method static synthetic a(Lcom/amap/api/col/s/bn;Lcom/amap/api/services/nearby/UploadInfo;)I
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lcom/amap/api/col/s/bn;->a(Lcom/amap/api/services/nearby/UploadInfo;)I

    move-result p0

    return p0
.end method

.method private a(Lcom/amap/api/services/nearby/UploadInfo;)I
    .locals 1

    .line 238
    iget-boolean v0, p0, Lcom/amap/api/col/s/bn;->i:Z

    if-eqz v0, :cond_0

    const/16 p1, 0x898

    return p1

    .line 242
    :cond_0
    invoke-direct {p0, p1}, Lcom/amap/api/col/s/bn;->b(Lcom/amap/api/services/nearby/UploadInfo;)I

    move-result p1

    return p1
.end method

.method static synthetic a(Lcom/amap/api/col/s/bn;)Lcom/amap/api/col/s/y;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/amap/api/col/s/bn;->d:Lcom/amap/api/col/s/y;

    return-object p0
.end method

.method private static a(Lcom/amap/api/services/nearby/NearbySearch$NearbyQuery;)Z
    .locals 1

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 388
    :cond_0
    invoke-virtual {p0}, Lcom/amap/api/services/nearby/NearbySearch$NearbyQuery;->getCenterPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p0

    if-nez p0, :cond_1

    return v0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method private static a(Ljava/lang/String;)Z
    .locals 1

    .line 246
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const-string v0, "^[a-z0-9A-Z_-]{1,32}$"

    .line 250
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    return p0
.end method

.method static synthetic b(Lcom/amap/api/col/s/bn;Lcom/amap/api/services/nearby/UploadInfo;)I
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lcom/amap/api/col/s/bn;->b(Lcom/amap/api/services/nearby/UploadInfo;)I

    move-result p0

    return p0
.end method

.method private b(Lcom/amap/api/services/nearby/UploadInfo;)I
    .locals 7

    .line 254
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/s/bn;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/s/w;->a(Landroid/content/Context;)Lcom/amap/api/col/s/w;

    if-nez p1, :cond_0

    const/16 p1, 0x89a

    return p1

    .line 259
    :cond_0
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v0

    .line 261
    sget-wide v2, Lcom/amap/api/col/s/bn;->e:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1964

    cmp-long v6, v2, v4

    if-gez v6, :cond_1

    const/16 p1, 0x89b

    return p1

    .line 264
    :cond_1
    sput-wide v0, Lcom/amap/api/col/s/bn;->e:J

    .line 266
    invoke-virtual {p1}, Lcom/amap/api/services/nearby/UploadInfo;->getUserID()Ljava/lang/String;

    move-result-object v0

    .line 271
    invoke-static {v0}, Lcom/amap/api/col/s/bn;->a(Ljava/lang/String;)Z

    move-result v1

    const/16 v2, 0x899

    if-nez v1, :cond_2

    return v2

    .line 275
    :cond_2
    iget-object v1, p0, Lcom/amap/api/col/s/bn;->h:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 276
    iput-object v0, p0, Lcom/amap/api/col/s/bn;->h:Ljava/lang/String;

    .line 278
    :cond_3
    iget-object v1, p0, Lcom/amap/api/col/s/bn;->h:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    return v2

    .line 281
    :cond_4
    invoke-virtual {p1}, Lcom/amap/api/services/nearby/UploadInfo;->getPoint()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 283
    iget-object v1, p0, Lcom/amap/api/col/s/bn;->g:Lcom/amap/api/services/core/LatLonPoint;

    invoke-virtual {v0, v1}, Lcom/amap/api/services/core/LatLonPoint;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_0

    .line 288
    :cond_5
    new-instance v1, Lcom/amap/api/col/s/ab;

    iget-object v2, p0, Lcom/amap/api/col/s/bn;->c:Landroid/content/Context;

    invoke-direct {v1, v2, p1}, Lcom/amap/api/col/s/ab;-><init>(Landroid/content/Context;Lcom/amap/api/services/nearby/UploadInfo;)V

    .line 291
    invoke-virtual {v1}, Lcom/amap/api/col/s/ab;->c()Ljava/lang/Object;

    .line 292
    invoke-virtual {v0}, Lcom/amap/api/services/core/LatLonPoint;->copy()Lcom/amap/api/services/core/LatLonPoint;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/s/bn;->g:Lcom/amap/api/services/core/LatLonPoint;
    :try_end_0
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x3e8

    return p1

    :cond_6
    :goto_0
    const/16 p1, 0x89c

    return p1

    :catchall_0
    const/16 p1, 0x76c

    return p1

    :catch_0
    move-exception p1

    .line 295
    invoke-virtual {p1}, Lcom/amap/api/services/core/AMapException;->getErrorCode()I

    move-result p1

    return p1
.end method

.method static synthetic b(Lcom/amap/api/col/s/bn;)Ljava/util/List;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/amap/api/col/s/bn;->a:Ljava/util/List;

    return-object p0
.end method

.method static synthetic c(Lcom/amap/api/col/s/bn;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 49
    invoke-direct {p0}, Lcom/amap/api/col/s/bn;->a()I

    move-result p0

    return p0
.end method

.method static synthetic d(Lcom/amap/api/col/s/bn;)Lcom/amap/api/services/nearby/UploadInfoCallback;
    .locals 0

    .line 49
    iget-object p0, p0, Lcom/amap/api/col/s/bn;->k:Lcom/amap/api/services/nearby/UploadInfoCallback;

    return-object p0
.end method


# virtual methods
.method public final declared-synchronized addNearbyListener(Lcom/amap/api/services/nearby/NearbySearch$NearbyListener;)V
    .locals 2

    monitor-enter p0

    .line 114
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/s/bn;->a:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 117
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    const-string v0, "NearbySearch"

    const-string v1, "addNearbyListener"

    .line 116
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/s/n;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 118
    monitor-exit p0

    return-void

    :catchall_1
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final clearUserInfoAsyn()V
    .locals 3

    .line 141
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/s/ax;->a()Lcom/amap/api/col/s/ax;

    move-result-object v0

    new-instance v1, Lcom/amap/api/col/s/bn$1;

    invoke-direct {v1, p0}, Lcom/amap/api/col/s/bn$1;-><init>(Lcom/amap/api/col/s/bn;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/col/s/ax;->a(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "NearbySearch"

    const-string v2, "clearUserInfoAsynThrowable"

    .line 161
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/s/n;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final declared-synchronized destroy()V
    .locals 3

    monitor-enter p0

    .line 399
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/s/bn;->j:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 402
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    const-string v1, "NearbySearch"

    const-string v2, "destryoy"

    .line 401
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/s/n;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 404
    monitor-exit p0

    return-void

    :catchall_1
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final declared-synchronized removeNearbyListener(Lcom/amap/api/services/nearby/NearbySearch$NearbyListener;)V
    .locals 2

    monitor-enter p0

    if-nez p1, :cond_0

    .line 127
    monitor-exit p0

    return-void

    .line 129
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/s/bn;->a:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 132
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    const-string v0, "NearbySearch"

    const-string v1, "removeNearbyListener"

    .line 131
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/s/n;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 133
    monitor-exit p0

    return-void

    :catchall_1
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final searchNearbyInfo(Lcom/amap/api/services/nearby/NearbySearch$NearbyQuery;)Lcom/amap/api/services/nearby/NearbySearchResult;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/services/core/AMapException;
        }
    .end annotation

    .line 368
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/s/bn;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/s/w;->a(Landroid/content/Context;)Lcom/amap/api/col/s/w;

    .line 369
    invoke-static {p1}, Lcom/amap/api/col/s/bn;->a(Lcom/amap/api/services/nearby/NearbySearch$NearbyQuery;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 372
    new-instance v0, Lcom/amap/api/col/s/aa;

    iget-object v1, p0, Lcom/amap/api/col/s/bn;->c:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Lcom/amap/api/col/s/aa;-><init>(Landroid/content/Context;Lcom/amap/api/services/nearby/NearbySearch$NearbyQuery;)V

    .line 374
    invoke-virtual {v0}, Lcom/amap/api/col/s/aa;->c()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/services/nearby/NearbySearchResult;

    return-object p1

    .line 370
    :cond_0
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    const-string v0, "\u65e0\u6548\u7684\u53c2\u6570 - IllegalArgumentException"

    invoke-direct {p1, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_0
    .catch Lcom/amap/api/services/core/AMapException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception p1

    const-string v0, "NearbySearch"

    const-string v1, "searchNearbyInfo"

    .line 379
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/s/n;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 380
    new-instance p1, Lcom/amap/api/services/core/AMapException;

    const-string v0, "\u672a\u77e5\u9519\u8bef"

    invoke-direct {p1, v0}, Lcom/amap/api/services/core/AMapException;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_0
    move-exception p1

    .line 377
    throw p1
.end method

.method public final searchNearbyInfoAsyn(Lcom/amap/api/services/nearby/NearbySearch$NearbyQuery;)V
    .locals 2

    .line 334
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/s/ax;->a()Lcom/amap/api/col/s/ax;

    move-result-object v0

    new-instance v1, Lcom/amap/api/col/s/bn$3;

    invoke-direct {v1, p0, p1}, Lcom/amap/api/col/s/bn$3;-><init>(Lcom/amap/api/col/s/bn;Lcom/amap/api/services/nearby/NearbySearch$NearbyQuery;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/col/s/ax;->a(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "NearbySearch"

    const-string v1, "searchNearbyInfoAsynThrowable"

    .line 356
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/s/n;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final setUserID(Ljava/lang/String;)V
    .locals 0

    .line 191
    iput-object p1, p0, Lcom/amap/api/col/s/bn;->b:Ljava/lang/String;

    return-void
.end method

.method public final declared-synchronized startUploadNearbyInfoAuto(Lcom/amap/api/services/nearby/UploadInfoCallback;I)V
    .locals 6

    monitor-enter p0

    const/16 v0, 0x1b58

    if-ge p2, v0, :cond_0

    const/16 p2, 0x1b58

    .line 205
    :cond_0
    :try_start_0
    iput-object p1, p0, Lcom/amap/api/col/s/bn;->k:Lcom/amap/api/services/nearby/UploadInfoCallback;

    .line 206
    iget-boolean p1, p0, Lcom/amap/api/col/s/bn;->i:Z

    if-eqz p1, :cond_1

    .line 207
    iget-object p1, p0, Lcom/amap/api/col/s/bn;->l:Ljava/util/TimerTask;

    if-eqz p1, :cond_1

    .line 208
    iget-object p1, p0, Lcom/amap/api/col/s/bn;->l:Ljava/util/TimerTask;

    invoke-virtual {p1}, Ljava/util/TimerTask;->cancel()Z

    :cond_1
    const/4 p1, 0x1

    .line 211
    iput-boolean p1, p0, Lcom/amap/api/col/s/bn;->i:Z

    .line 212
    new-instance v1, Lcom/amap/api/col/s/bn$a;

    const/4 p1, 0x0

    invoke-direct {v1, p0, p1}, Lcom/amap/api/col/s/bn$a;-><init>(Lcom/amap/api/col/s/bn;B)V

    iput-object v1, p0, Lcom/amap/api/col/s/bn;->l:Ljava/util/TimerTask;

    .line 214
    iget-object v0, p0, Lcom/amap/api/col/s/bn;->j:Ljava/util/Timer;

    const-wide/16 v2, 0x0

    int-to-long v4, p2

    invoke-virtual/range {v0 .. v5}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 217
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    const-string p2, "NearbySearch"

    const-string v0, "startUploadNearbyInfoAuto"

    .line 216
    invoke-static {p1, p2, v0}, Lcom/amap/api/col/s/n;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 218
    monitor-exit p0

    return-void

    :catchall_1
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final declared-synchronized stopUploadNearbyInfoAuto()V
    .locals 3

    monitor-enter p0

    .line 225
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/s/bn;->l:Ljava/util/TimerTask;

    if-eqz v0, :cond_0

    .line 226
    iget-object v0, p0, Lcom/amap/api/col/s/bn;->l:Ljava/util/TimerTask;

    invoke-virtual {v0}, Ljava/util/TimerTask;->cancel()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_1
    const-string v1, "NearbySearch"

    const-string v2, "stopUploadNearbyInfoAuto"

    .line 229
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/s/n;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    const/4 v0, 0x0

    .line 231
    iput-boolean v0, p0, Lcom/amap/api/col/s/bn;->i:Z

    const/4 v0, 0x0

    .line 232
    iput-object v0, p0, Lcom/amap/api/col/s/bn;->l:Ljava/util/TimerTask;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 234
    monitor-exit p0

    return-void

    :catchall_1
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final uploadNearbyInfoAsyn(Lcom/amap/api/services/nearby/UploadInfo;)V
    .locals 2

    .line 307
    iget-object v0, p0, Lcom/amap/api/col/s/bn;->f:Ljava/util/concurrent/ExecutorService;

    if-nez v0, :cond_0

    .line 308
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/s/bn;->f:Ljava/util/concurrent/ExecutorService;

    .line 310
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/s/bn;->f:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/amap/api/col/s/bn$2;

    invoke-direct {v1, p0, p1}, Lcom/amap/api/col/s/bn$2;-><init>(Lcom/amap/api/col/s/bn;Lcom/amap/api/services/nearby/UploadInfo;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

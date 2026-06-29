.class public final Lcom/autonavi/aps/amapapi/trans/a;
.super Ljava/lang/Object;
.source "AMapDnsManager.java"


# static fields
.field public static a:I = 0x1

.field public static b:I = 0x2

.field private static e:Lcom/autonavi/aps/amapapi/trans/a;


# instance fields
.field private c:J

.field private d:Z

.field private f:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private g:Lcom/autonavi/aps/amapapi/d;

.field private h:Lcom/autonavi/aps/amapapi/d;

.field private i:J

.field private j:Landroid/content/Context;

.field private k:Ljava/lang/String;

.field private l:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 37
    iput-wide v0, p0, Lcom/autonavi/aps/amapapi/trans/a;->c:J

    const/4 v0, 0x0

    .line 39
    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/trans/a;->d:Z

    .line 43
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/autonavi/aps/amapapi/trans/a;->f:Ljava/util/ArrayList;

    .line 49
    new-instance v1, Lcom/autonavi/aps/amapapi/d;

    invoke-direct {v1}, Lcom/autonavi/aps/amapapi/d;-><init>()V

    iput-object v1, p0, Lcom/autonavi/aps/amapapi/trans/a;->g:Lcom/autonavi/aps/amapapi/d;

    .line 51
    new-instance v1, Lcom/autonavi/aps/amapapi/d;

    invoke-direct {v1}, Lcom/autonavi/aps/amapapi/d;-><init>()V

    iput-object v1, p0, Lcom/autonavi/aps/amapapi/trans/a;->h:Lcom/autonavi/aps/amapapi/d;

    const-wide/32 v1, 0x1d4c0

    .line 53
    iput-wide v1, p0, Lcom/autonavi/aps/amapapi/trans/a;->i:J

    .line 269
    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/trans/a;->l:Z

    .line 66
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/trans/a;->j:Landroid/content/Context;

    return-void
.end method

.method static synthetic a(Lcom/autonavi/aps/amapapi/trans/a;J)J
    .locals 0

    .line 31
    iput-wide p1, p0, Lcom/autonavi/aps/amapapi/trans/a;->i:J

    return-wide p1
.end method

.method static synthetic a(Lcom/autonavi/aps/amapapi/trans/a;)Landroid/content/Context;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/autonavi/aps/amapapi/trans/a;->j:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic a(Lcom/autonavi/aps/amapapi/trans/a;I)Lcom/autonavi/aps/amapapi/d;
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Lcom/autonavi/aps/amapapi/trans/a;->b(I)Lcom/autonavi/aps/amapapi/d;

    move-result-object p0

    return-object p0
.end method

.method public static declared-synchronized a(Landroid/content/Context;)Lcom/autonavi/aps/amapapi/trans/a;
    .locals 2

    const-class v0, Lcom/autonavi/aps/amapapi/trans/a;

    monitor-enter v0

    .line 59
    :try_start_0
    sget-object v1, Lcom/autonavi/aps/amapapi/trans/a;->e:Lcom/autonavi/aps/amapapi/trans/a;

    if-nez v1, :cond_0

    .line 60
    new-instance v1, Lcom/autonavi/aps/amapapi/trans/a;

    invoke-direct {v1, p0}, Lcom/autonavi/aps/amapapi/trans/a;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/autonavi/aps/amapapi/trans/a;->e:Lcom/autonavi/aps/amapapi/trans/a;

    .line 62
    :cond_0
    sget-object p0, Lcom/autonavi/aps/amapapi/trans/a;->e:Lcom/autonavi/aps/amapapi/trans/a;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method static synthetic a([Ljava/lang/String;[Ljava/lang/String;)Z
    .locals 0

    .line 31
    invoke-static {p0, p1}, Lcom/autonavi/aps/amapapi/trans/a;->b([Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic a(Lorg/json/JSONArray;I)[Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 31
    invoke-static {p0, p1}, Lcom/autonavi/aps/amapapi/trans/a;->b(Lorg/json/JSONArray;I)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private b(I)Lcom/autonavi/aps/amapapi/d;
    .locals 1

    .line 70
    sget v0, Lcom/autonavi/aps/amapapi/trans/a;->b:I

    if-ne p1, v0, :cond_0

    .line 71
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/trans/a;->h:Lcom/autonavi/aps/amapapi/d;

    return-object p1

    .line 74
    :cond_0
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/trans/a;->g:Lcom/autonavi/aps/amapapi/d;

    return-object p1
.end method

.method static synthetic b(Lcom/autonavi/aps/amapapi/trans/a;I)V
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Lcom/autonavi/aps/amapapi/trans/a;->f(I)V

    return-void
.end method

.method private declared-synchronized b(ZI)V
    .locals 6

    monitor-enter p0

    if-nez p1, :cond_0

    .line 272
    :try_start_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/a;->p()Z

    move-result p1

    if-nez p1, :cond_0

    iget-boolean p1, p0, Lcom/autonavi/aps/amapapi/trans/a;->l:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_0

    .line 273
    monitor-exit p0

    return-void

    .line 276
    :cond_0
    :try_start_1
    iget-wide v0, p0, Lcom/autonavi/aps/amapapi/trans/a;->c:J

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-eqz p1, :cond_2

    .line 277
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 278
    iget-wide v2, p0, Lcom/autonavi/aps/amapapi/trans/a;->c:J

    sub-long v2, v0, v2

    iget-wide v4, p0, Lcom/autonavi/aps/amapapi/trans/a;->i:J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    cmp-long p1, v2, v4

    if-gez p1, :cond_1

    .line 279
    monitor-exit p0

    return-void

    .line 282
    :cond_1
    :try_start_2
    iget-wide v2, p0, Lcom/autonavi/aps/amapapi/trans/a;->c:J
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    sub-long/2addr v0, v2

    const-wide/32 v2, 0xea60

    cmp-long p1, v0, v2

    if-gez p1, :cond_2

    .line 283
    monitor-exit p0

    return-void

    .line 287
    :cond_2
    :try_start_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/autonavi/aps/amapapi/trans/a;->c:J

    const/4 p1, 0x1

    .line 288
    iput-boolean p1, p0, Lcom/autonavi/aps/amapapi/trans/a;->l:Z

    .line 290
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p1

    .line 291
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 293
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, p1, v2

    .line 294
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ":"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StackTraceElement;->getLineNumber()I

    move-result v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "),"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 298
    :cond_3
    invoke-static {}, Lcom/amap/api/col/3l/jd;->a()Lcom/amap/api/col/3l/jd;

    move-result-object p1

    new-instance v0, Lcom/autonavi/aps/amapapi/trans/a$1;

    invoke-direct {v0, p0, p2}, Lcom/autonavi/aps/amapapi/trans/a$1;-><init>(Lcom/autonavi/aps/amapapi/trans/a;I)V

    invoke-virtual {p1, v0}, Lcom/amap/api/col/3l/jd;->a(Lcom/amap/api/col/3l/je;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 359
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private static b([Ljava/lang/String;[Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_5

    .line 249
    array-length v1, p0

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    if-eqz p1, :cond_5

    .line 252
    array-length v1, p1

    if-nez v1, :cond_1

    goto :goto_1

    .line 255
    :cond_1
    array-length v1, p0

    array-length v2, p1

    if-eq v1, v2, :cond_2

    return v0

    .line 258
    :cond_2
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_4

    .line 260
    aget-object v3, p0, v2

    aget-object v4, p1, v2

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    return v0

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    const/4 p0, 0x1

    return p0

    :cond_5
    :goto_1
    return v0
.end method

.method private static b(Lorg/json/JSONArray;I)[Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_4

    .line 362
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 365
    :cond_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    .line 366
    new-array v2, v1, [Ljava/lang/String;

    :goto_0
    if-ge v0, v1, :cond_3

    .line 368
    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 370
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 374
    sget v4, Lcom/autonavi/aps/amapapi/trans/a;->b:I

    if-ne p1, v4, :cond_1

    .line 375
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "["

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 378
    :cond_1
    aput-object v3, v2, v0

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    return-object v2

    :cond_4
    :goto_1
    new-array p0, v0, [Ljava/lang/String;

    return-object p0
.end method

.method private static c(I)Ljava/lang/String;
    .locals 1

    .line 78
    sget v0, Lcom/autonavi/aps/amapapi/trans/a;->b:I

    if-ne p0, v0, :cond_0

    const-string p0, "last_ip_6"

    return-object p0

    :cond_0
    const-string p0, "last_ip_4"

    return-object p0
.end method

.method private d(I)V
    .locals 2

    .line 178
    invoke-direct {p0, p1}, Lcom/autonavi/aps/amapapi/trans/a;->b(I)Lcom/autonavi/aps/amapapi/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/d;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 180
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/trans/a;->j:Landroid/content/Context;

    const-string v1, "cbG9jaXA"

    invoke-static {v0, v1}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 181
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/trans/a;->c(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;)V

    .line 182
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;)V

    .line 183
    invoke-direct {p0, p1}, Lcom/autonavi/aps/amapapi/trans/a;->b(I)Lcom/autonavi/aps/amapapi/d;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/autonavi/aps/amapapi/d;->a(Z)V

    :cond_0
    return-void
.end method

.method private e(I)Ljava/lang/String;
    .locals 6

    const/4 v0, 0x0

    .line 194
    invoke-direct {p0, v0, p1}, Lcom/autonavi/aps/amapapi/trans/a;->b(ZI)V

    .line 196
    invoke-direct {p0, p1}, Lcom/autonavi/aps/amapapi/trans/a;->b(I)Lcom/autonavi/aps/amapapi/d;

    move-result-object v1

    invoke-virtual {v1}, Lcom/autonavi/aps/amapapi/d;->a()[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 198
    array-length v2, v1

    if-lez v2, :cond_3

    .line 199
    array-length v2, v1

    :goto_0
    const/4 v3, 0x0

    if-ge v0, v2, :cond_1

    aget-object v4, v1, v0

    .line 200
    iget-object v5, p0, Lcom/autonavi/aps/amapapi/trans/a;->f:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    move-object v4, v3

    .line 206
    :goto_1
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    return-object v3

    .line 210
    :cond_2
    invoke-direct {p0, p1}, Lcom/autonavi/aps/amapapi/trans/a;->b(I)Lcom/autonavi/aps/amapapi/d;

    move-result-object p1

    invoke-virtual {p1, v4}, Lcom/autonavi/aps/amapapi/d;->a(Ljava/lang/String;)V

    return-object v4

    .line 214
    :cond_3
    invoke-direct {p0, p1}, Lcom/autonavi/aps/amapapi/trans/a;->g(I)V

    .line 215
    invoke-direct {p0, p1}, Lcom/autonavi/aps/amapapi/trans/a;->b(I)Lcom/autonavi/aps/amapapi/d;

    move-result-object p1

    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/d;->b()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private f(I)V
    .locals 3

    .line 220
    invoke-direct {p0, p1}, Lcom/autonavi/aps/amapapi/trans/a;->b(I)Lcom/autonavi/aps/amapapi/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/d;->a()[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-direct {p0, p1}, Lcom/autonavi/aps/amapapi/trans/a;->b(I)Lcom/autonavi/aps/amapapi/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/d;->a()[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    if-gtz v0, :cond_0

    goto :goto_0

    .line 224
    :cond_0
    invoke-direct {p0, p1}, Lcom/autonavi/aps/amapapi/trans/a;->b(I)Lcom/autonavi/aps/amapapi/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/d;->a()[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    .line 227
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/trans/a;->k:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/trans/a;->f:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 228
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/trans/a;->k:Ljava/lang/String;

    .line 229
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/trans/a;->j:Landroid/content/Context;

    const-string v2, "cbG9jaXA"

    invoke-static {v1, v2}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 230
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/trans/a;->c(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, v0}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V

    .line 231
    invoke-static {v1}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private g(I)V
    .locals 4

    .line 237
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/trans/a;->j:Landroid/content/Context;

    invoke-static {p1}, Lcom/autonavi/aps/amapapi/trans/a;->c(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "cbG9jaXA"

    const/4 v3, 0x0

    invoke-static {v0, v2, v1, v3}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 240
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/trans/a;->f:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 241
    invoke-direct {p0, p1}, Lcom/autonavi/aps/amapapi/trans/a;->b(I)Lcom/autonavi/aps/amapapi/d;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/autonavi/aps/amapapi/d;->a(Ljava/lang/String;)V

    .line 242
    invoke-direct {p0, p1}, Lcom/autonavi/aps/amapapi/trans/a;->b(I)Lcom/autonavi/aps/amapapi/d;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/autonavi/aps/amapapi/d;->b(Ljava/lang/String;)V

    .line 243
    invoke-direct {p0, p1}, Lcom/autonavi/aps/amapapi/trans/a;->b(I)Lcom/autonavi/aps/amapapi/d;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/autonavi/aps/amapapi/d;->a(Z)V

    :cond_0
    return-void
.end method


# virtual methods
.method public final a(Lcom/autonavi/aps/amapapi/trans/d;I)Ljava/lang/String;
    .locals 6

    const/4 v0, 0x0

    .line 88
    :try_start_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/a;->q()Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    if-eqz p1, :cond_5

    .line 94
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/trans/d;->getURL()Ljava/lang/String;

    move-result-object v1

    .line 97
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 98
    invoke-virtual {v2}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v2

    const-string v3, "http://abroad.apilocate.amap.com/mobile/binary"

    .line 105
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    const-string v3, "abroad.apilocate.amap.com"

    .line 106
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_2

    :cond_1
    const-string v3, "apilocate.amap.com"

    .line 110
    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v3, "httpdns.apilocate.amap.com"

    goto :goto_0

    :cond_2
    move-object v3, v2

    .line 115
    :goto_0
    invoke-static {v3}, Lcom/amap/api/col/3l/fk;->g(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_3

    return-object v0

    .line 119
    :cond_3
    invoke-direct {p0, p2}, Lcom/autonavi/aps/amapapi/trans/a;->e(I)Ljava/lang/String;

    move-result-object v4

    .line 123
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_5

    .line 127
    invoke-virtual {v1, v2, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/autonavi/aps/amapapi/trans/d;->c(Ljava/lang/String;)V

    .line 133
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/trans/d;->getRequestHead()Ljava/util/Map;

    move-result-object v1

    const-string v2, "host"

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 138
    invoke-virtual {p1, v3}, Lcom/autonavi/aps/amapapi/trans/d;->d(Ljava/lang/String;)V

    .line 140
    sget v1, Lcom/autonavi/aps/amapapi/trans/a;->b:I

    if-ne p2, v1, :cond_4

    const/4 p2, 0x1

    goto :goto_1

    :cond_4
    const/4 p2, 0x0

    :goto_1
    invoke-virtual {p1, p2}, Lcom/autonavi/aps/amapapi/trans/d;->setIPV6Request(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v4

    :catchall_0
    :cond_5
    :goto_2
    return-object v0
.end method

.method public final a(I)V
    .locals 2

    .line 151
    invoke-direct {p0, p1}, Lcom/autonavi/aps/amapapi/trans/a;->b(I)Lcom/autonavi/aps/amapapi/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/d;->e()Z

    move-result v0

    if-nez v0, :cond_0

    .line 152
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/trans/a;->f:Ljava/util/ArrayList;

    invoke-direct {p0, p1}, Lcom/autonavi/aps/amapapi/trans/a;->b(I)Lcom/autonavi/aps/amapapi/d;

    move-result-object v1

    invoke-virtual {v1}, Lcom/autonavi/aps/amapapi/d;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 153
    invoke-direct {p0, p1}, Lcom/autonavi/aps/amapapi/trans/a;->d(I)V

    const/4 v0, 0x1

    .line 154
    invoke-direct {p0, v0, p1}, Lcom/autonavi/aps/amapapi/trans/a;->b(ZI)V

    return-void

    .line 157
    :cond_0
    invoke-direct {p0, p1}, Lcom/autonavi/aps/amapapi/trans/a;->d(I)V

    return-void
.end method

.method public final a(ZI)V
    .locals 2

    .line 162
    invoke-direct {p0, p2}, Lcom/autonavi/aps/amapapi/trans/a;->b(I)Lcom/autonavi/aps/amapapi/d;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/autonavi/aps/amapapi/d;->b(Z)V

    if-eqz p1, :cond_0

    .line 164
    invoke-direct {p0, p2}, Lcom/autonavi/aps/amapapi/trans/a;->b(I)Lcom/autonavi/aps/amapapi/d;

    move-result-object p1

    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/d;->c()Ljava/lang/String;

    move-result-object p1

    .line 165
    invoke-direct {p0, p2}, Lcom/autonavi/aps/amapapi/trans/a;->b(I)Lcom/autonavi/aps/amapapi/d;

    move-result-object v0

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/d;->b()Ljava/lang/String;

    move-result-object v0

    .line 166
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 168
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/trans/a;->j:Landroid/content/Context;

    const-string v1, "cbG9jaXA"

    invoke-static {p1, v1}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 169
    invoke-static {p2}, Lcom/autonavi/aps/amapapi/trans/a;->c(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, v0}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;)V

    :cond_0
    return-void
.end method

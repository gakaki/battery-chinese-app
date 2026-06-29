.class public Lcom/amap/api/col/3sl/iz;
.super Ljava/lang/Object;
.source "AAIDManager.java"


# static fields
.field private static a:Lcom/amap/api/col/3sl/iz; = null

.field private static b:Z = false

.field private static c:Z = false


# instance fields
.field private d:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3sl/iz;->d:Landroid/content/Context;

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/amap/api/col/3sl/iz;
    .locals 2

    sget-object v0, Lcom/amap/api/col/3sl/iz;->a:Lcom/amap/api/col/3sl/iz;

    if-nez v0, :cond_1

    const-class v0, Lcom/amap/api/col/3sl/iz;

    .line 36
    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/amap/api/col/3sl/iz;->a:Lcom/amap/api/col/3sl/iz;

    if-nez v1, :cond_0

    .line 38
    new-instance v1, Lcom/amap/api/col/3sl/iz;

    invoke-direct {v1, p0}, Lcom/amap/api/col/3sl/iz;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/amap/api/col/3sl/iz;->a:Lcom/amap/api/col/3sl/iz;

    .line 40
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :goto_0
    sget-object p0, Lcom/amap/api/col/3sl/iz;->a:Lcom/amap/api/col/3sl/iz;

    return-object p0
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/iz;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Lcom/amap/api/col/3sl/iz;->b()V

    return-void
.end method

.method private b()V
    .locals 7

    const-string v0, ""

    const/4 v1, 0x0

    :try_start_0
    sget-boolean v2, Lcom/amap/api/col/3sl/iz;->b:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    sput-boolean v1, Lcom/amap/api/col/3sl/iz;->b:Z

    return-void

    :cond_0
    const/4 v2, 0x1

    :try_start_1
    sput-boolean v2, Lcom/amap/api/col/3sl/iz;->b:Z

    .line 127
    new-instance v2, Lcom/amap/api/col/3sl/ix;

    iget-object v3, p0, Lcom/amap/api/col/3sl/iz;->d:Landroid/content/Context;

    invoke-direct {v2, v3}, Lcom/amap/api/col/3sl/ix;-><init>(Landroid/content/Context;)V

    .line 128
    new-instance v3, Lcom/amap/api/col/3sl/kv;

    invoke-direct {v3}, Lcom/amap/api/col/3sl/kv;-><init>()V

    .line 129
    invoke-static {v2}, Lcom/amap/api/col/3sl/kv;->a(Lcom/amap/api/col/3sl/lc;)Lcom/amap/api/col/3sl/ld;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 133
    iget-object v3, v3, Lcom/amap/api/col/3sl/ld;->a:[B

    const-string v4, "YWDR1a2R2WEd0M3RXdHRocg=="

    .line 134
    invoke-static {v4}, Lcom/amap/api/col/3sl/iu;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    .line 133
    invoke-static {v3, v4}, Lcom/amap/api/col/3sl/iy;->a([B[B)[B

    move-result-object v3

    .line 135
    invoke-static {v3}, Lcom/amap/api/col/3sl/iu;->a([B)Ljava/lang/String;

    move-result-object v3

    .line 136
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v3, "suc"

    .line 137
    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v3, p0, Lcom/amap/api/col/3sl/iz;->d:Landroid/content/Context;

    .line 140
    iget-object v5, v2, Lcom/amap/api/col/3sl/ix;->a:Ljava/lang/String;

    invoke-static {v3, v5}, Lcom/amap/api/col/3sl/iv;->f(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/amap/api/col/3sl/iz;->d:Landroid/content/Context;

    .line 141
    iget-object v5, v2, Lcom/amap/api/col/3sl/ix;->b:Ljava/lang/String;

    invoke-static {v3, v5}, Lcom/amap/api/col/3sl/iv;->g(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/amap/api/col/3sl/iz;->d:Landroid/content/Context;

    .line 142
    iget-object v5, v2, Lcom/amap/api/col/3sl/ix;->c:Ljava/lang/String;

    invoke-static {v3, v5}, Lcom/amap/api/col/3sl/iv;->h(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/amap/api/col/3sl/iz;->d:Landroid/content/Context;

    .line 144
    iget-object v5, v2, Lcom/amap/api/col/3sl/ix;->d:Ljava/lang/String;

    invoke-static {v3, v5}, Lcom/amap/api/col/3sl/iv;->i(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/amap/api/col/3sl/iz;->d:Landroid/content/Context;

    .line 145
    iget-object v5, v2, Lcom/amap/api/col/3sl/ix;->e:Ljava/lang/String;

    invoke-static {v3, v5}, Lcom/amap/api/col/3sl/iv;->j(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/amap/api/col/3sl/iz;->d:Landroid/content/Context;

    .line 146
    iget-object v5, v2, Lcom/amap/api/col/3sl/ix;->f:Ljava/lang/String;

    invoke-static {v3, v5}, Lcom/amap/api/col/3sl/iv;->k(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/amap/api/col/3sl/iz;->d:Landroid/content/Context;

    .line 147
    iget-object v5, v2, Lcom/amap/api/col/3sl/ix;->g:Ljava/lang/String;

    invoke-static {v3, v5}, Lcom/amap/api/col/3sl/iv;->l(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/amap/api/col/3sl/iz;->d:Landroid/content/Context;

    .line 149
    iget-object v5, v2, Lcom/amap/api/col/3sl/ix;->i:Ljava/lang/String;

    invoke-static {v3, v5}, Lcom/amap/api/col/3sl/iv;->b(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/amap/api/col/3sl/iz;->d:Landroid/content/Context;

    .line 150
    iget-object v2, v2, Lcom/amap/api/col/3sl/ix;->h:Ljava/lang/String;

    invoke-static {v3, v2}, Lcom/amap/api/col/3sl/iv;->m(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/iz;->d:Landroid/content/Context;

    .line 152
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    invoke-static {v2, v5, v6}, Lcom/amap/api/col/3sl/iv;->a(Landroid/content/Context;J)V

    const-string v2, "aaid"

    .line 154
    invoke-virtual {v4, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "resetToken"

    .line 155
    invoke-virtual {v4, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "uabc"

    .line 156
    invoke-virtual {v4, v5, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 157
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    iget-object v4, p0, Lcom/amap/api/col/3sl/iz;->d:Landroid/content/Context;

    .line 158
    invoke-static {v4, v2}, Lcom/amap/api/col/3sl/iv;->c(Landroid/content/Context;Ljava/lang/String;)V

    .line 160
    :cond_1
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, p0, Lcom/amap/api/col/3sl/iz;->d:Landroid/content/Context;

    .line 161
    invoke-static {v2, v3}, Lcom/amap/api/col/3sl/iv;->e(Landroid/content/Context;Ljava/lang/String;)V

    .line 163
    :cond_2
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    iget-object v2, p0, Lcom/amap/api/col/3sl/iz;->d:Landroid/content/Context;

    .line 164
    invoke-static {v2, v0}, Lcom/amap/api/col/3sl/iv;->d(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_3
    sput-boolean v1, Lcom/amap/api/col/3sl/iz;->b:Z

    return-void

    :catchall_0
    sput-boolean v1, Lcom/amap/api/col/3sl/iz;->b:Z

    return-void
.end method

.method static synthetic b(Lcom/amap/api/col/3sl/iz;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Lcom/amap/api/col/3sl/iz;->c()V

    return-void
.end method

.method private c()V
    .locals 7

    const-string v0, ""

    const/4 v1, 0x0

    :try_start_0
    sget-boolean v2, Lcom/amap/api/col/3sl/iz;->c:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    sput-boolean v1, Lcom/amap/api/col/3sl/iz;->c:Z

    return-void

    :cond_0
    const/4 v2, 0x1

    :try_start_1
    sput-boolean v2, Lcom/amap/api/col/3sl/iz;->c:Z

    .line 186
    new-instance v2, Lcom/amap/api/col/3sl/ja;

    iget-object v3, p0, Lcom/amap/api/col/3sl/iz;->d:Landroid/content/Context;

    invoke-direct {v2, v3}, Lcom/amap/api/col/3sl/ja;-><init>(Landroid/content/Context;)V

    .line 187
    new-instance v3, Lcom/amap/api/col/3sl/kv;

    invoke-direct {v3}, Lcom/amap/api/col/3sl/kv;-><init>()V

    .line 188
    invoke-static {v2}, Lcom/amap/api/col/3sl/kv;->a(Lcom/amap/api/col/3sl/lc;)Lcom/amap/api/col/3sl/ld;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 192
    iget-object v3, v3, Lcom/amap/api/col/3sl/ld;->a:[B

    const-string v4, "YWDR1a2R2WEd0M3RXdHRocg=="

    .line 193
    invoke-static {v4}, Lcom/amap/api/col/3sl/iu;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    .line 192
    invoke-static {v3, v4}, Lcom/amap/api/col/3sl/iy;->a([B[B)[B

    move-result-object v3

    .line 194
    invoke-static {v3}, Lcom/amap/api/col/3sl/iu;->a([B)Ljava/lang/String;

    move-result-object v3

    .line 195
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v3, "suc"

    .line 197
    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v3, p0, Lcom/amap/api/col/3sl/iz;->d:Landroid/content/Context;

    .line 200
    iget-object v5, v2, Lcom/amap/api/col/3sl/ja;->a:Ljava/lang/String;

    invoke-static {v3, v5}, Lcom/amap/api/col/3sl/iv;->f(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/amap/api/col/3sl/iz;->d:Landroid/content/Context;

    .line 201
    iget-object v5, v2, Lcom/amap/api/col/3sl/ja;->b:Ljava/lang/String;

    invoke-static {v3, v5}, Lcom/amap/api/col/3sl/iv;->g(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/amap/api/col/3sl/iz;->d:Landroid/content/Context;

    .line 202
    iget-object v5, v2, Lcom/amap/api/col/3sl/ja;->c:Ljava/lang/String;

    invoke-static {v3, v5}, Lcom/amap/api/col/3sl/iv;->h(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/amap/api/col/3sl/iz;->d:Landroid/content/Context;

    .line 204
    iget-object v5, v2, Lcom/amap/api/col/3sl/ja;->d:Ljava/lang/String;

    invoke-static {v3, v5}, Lcom/amap/api/col/3sl/iv;->i(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/amap/api/col/3sl/iz;->d:Landroid/content/Context;

    .line 205
    iget-object v5, v2, Lcom/amap/api/col/3sl/ja;->e:Ljava/lang/String;

    invoke-static {v3, v5}, Lcom/amap/api/col/3sl/iv;->j(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/amap/api/col/3sl/iz;->d:Landroid/content/Context;

    .line 206
    iget-object v5, v2, Lcom/amap/api/col/3sl/ja;->f:Ljava/lang/String;

    invoke-static {v3, v5}, Lcom/amap/api/col/3sl/iv;->k(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/amap/api/col/3sl/iz;->d:Landroid/content/Context;

    .line 207
    iget-object v5, v2, Lcom/amap/api/col/3sl/ja;->g:Ljava/lang/String;

    invoke-static {v3, v5}, Lcom/amap/api/col/3sl/iv;->l(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/amap/api/col/3sl/iz;->d:Landroid/content/Context;

    .line 209
    iget-object v5, v2, Lcom/amap/api/col/3sl/ja;->i:Ljava/lang/String;

    invoke-static {v3, v5}, Lcom/amap/api/col/3sl/iv;->b(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/amap/api/col/3sl/iz;->d:Landroid/content/Context;

    .line 210
    iget-object v2, v2, Lcom/amap/api/col/3sl/ja;->h:Ljava/lang/String;

    invoke-static {v3, v2}, Lcom/amap/api/col/3sl/iv;->m(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/iz;->d:Landroid/content/Context;

    .line 212
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    invoke-static {v2, v5, v6}, Lcom/amap/api/col/3sl/iv;->a(Landroid/content/Context;J)V

    const-string v2, "aaid"

    .line 214
    invoke-virtual {v4, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "resetToken"

    .line 215
    invoke-virtual {v4, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "uabc"

    .line 216
    invoke-virtual {v4, v5, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 217
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    iget-object v4, p0, Lcom/amap/api/col/3sl/iz;->d:Landroid/content/Context;

    .line 218
    invoke-static {v4, v2}, Lcom/amap/api/col/3sl/iv;->c(Landroid/content/Context;Ljava/lang/String;)V

    .line 220
    :cond_1
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, p0, Lcom/amap/api/col/3sl/iz;->d:Landroid/content/Context;

    .line 221
    invoke-static {v2, v3}, Lcom/amap/api/col/3sl/iv;->e(Landroid/content/Context;Ljava/lang/String;)V

    .line 223
    :cond_2
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    iget-object v2, p0, Lcom/amap/api/col/3sl/iz;->d:Landroid/content/Context;

    .line 224
    invoke-static {v2, v0}, Lcom/amap/api/col/3sl/iv;->d(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_3
    sput-boolean v1, Lcom/amap/api/col/3sl/iz;->c:Z

    return-void

    :catchall_0
    sput-boolean v1, Lcom/amap/api/col/3sl/iz;->c:Z

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .locals 6

    const-string v0, ""

    .line 52
    :try_start_0
    sget-boolean v1, Lcom/amap/api/col/3sl/iw;->d:Z

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/amap/api/col/3sl/iz;->d:Landroid/content/Context;

    .line 53
    invoke-static {v1}, Lcom/amap/api/col/3sl/iv;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/amap/api/col/3sl/iz;->d:Landroid/content/Context;

    .line 54
    invoke-static {v1}, Lcom/amap/api/col/3sl/iv;->d(Landroid/content/Context;)J

    move-result-wide v1

    .line 55
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    .line 57
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 1100
    invoke-static {}, Lcom/amap/api/col/3sl/md;->a()Lcom/amap/api/col/3sl/md;

    move-result-object v1

    new-instance v2, Lcom/amap/api/col/3sl/iz$1;

    invoke-direct {v2, p0}, Lcom/amap/api/col/3sl/iz$1;-><init>(Lcom/amap/api/col/3sl/iz;)V

    invoke-virtual {v1, v2}, Lcom/amap/api/col/3sl/md;->a(Lcom/amap/api/col/3sl/me;)V

    goto :goto_0

    :cond_0
    sub-long/2addr v3, v1

    .line 60
    sget-wide v1, Lcom/amap/api/col/3sl/iw;->b:J

    cmp-long v5, v3, v1

    if-lez v5, :cond_1

    .line 1111
    invoke-static {}, Lcom/amap/api/col/3sl/md;->a()Lcom/amap/api/col/3sl/md;

    move-result-object v1

    new-instance v2, Lcom/amap/api/col/3sl/iz$2;

    invoke-direct {v2, p0}, Lcom/amap/api/col/3sl/iz$2;-><init>(Lcom/amap/api/col/3sl/iz;)V

    invoke-virtual {v1, v2}, Lcom/amap/api/col/3sl/md;->a(Lcom/amap/api/col/3sl/me;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    :goto_0
    return-object v0
.end method

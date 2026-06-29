.class public Lcom/amap/api/col/s/cn;
.super Ljava/lang/Object;
.source "AAIDManager.java"


# static fields
.field private static a:Lcom/amap/api/col/s/cn; = null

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

    .line 31
    iput-object p1, p0, Lcom/amap/api/col/s/cn;->d:Landroid/content/Context;

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/amap/api/col/s/cn;
    .locals 2

    .line 35
    sget-object v0, Lcom/amap/api/col/s/cn;->a:Lcom/amap/api/col/s/cn;

    if-nez v0, :cond_1

    .line 36
    const-class v0, Lcom/amap/api/col/s/cn;

    monitor-enter v0

    .line 37
    :try_start_0
    sget-object v1, Lcom/amap/api/col/s/cn;->a:Lcom/amap/api/col/s/cn;

    if-nez v1, :cond_0

    .line 38
    new-instance v1, Lcom/amap/api/col/s/cn;

    invoke-direct {v1, p0}, Lcom/amap/api/col/s/cn;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/amap/api/col/s/cn;->a:Lcom/amap/api/col/s/cn;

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

    .line 42
    :cond_1
    :goto_0
    sget-object p0, Lcom/amap/api/col/s/cn;->a:Lcom/amap/api/col/s/cn;

    return-object p0
.end method

.method static synthetic a(Lcom/amap/api/col/s/cn;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Lcom/amap/api/col/s/cn;->b()V

    return-void
.end method

.method private b()V
    .locals 7

    const-string v0, ""

    const/4 v1, 0x0

    .line 123
    :try_start_0
    sget-boolean v2, Lcom/amap/api/col/s/cn;->b:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    .line 172
    sput-boolean v1, Lcom/amap/api/col/s/cn;->b:Z

    return-void

    :cond_0
    const/4 v2, 0x1

    .line 126
    :try_start_1
    sput-boolean v2, Lcom/amap/api/col/s/cn;->b:Z

    .line 127
    new-instance v2, Lcom/amap/api/col/s/cl;

    iget-object v3, p0, Lcom/amap/api/col/s/cn;->d:Landroid/content/Context;

    invoke-direct {v2, v3}, Lcom/amap/api/col/s/cl;-><init>(Landroid/content/Context;)V

    .line 128
    new-instance v3, Lcom/amap/api/col/s/dt;

    invoke-direct {v3}, Lcom/amap/api/col/s/dt;-><init>()V

    .line 129
    invoke-static {v2}, Lcom/amap/api/col/s/dt;->a(Lcom/amap/api/col/s/dz;)Lcom/amap/api/col/s/ea;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 133
    iget-object v3, v3, Lcom/amap/api/col/s/ea;->a:[B

    const-string v4, "YWDR1a2R2WEd0M3RXdHRocg=="

    .line 134
    invoke-static {v4}, Lcom/amap/api/col/s/ci;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    .line 133
    invoke-static {v3, v4}, Lcom/amap/api/col/s/cm;->a([B[B)[B

    move-result-object v3

    .line 135
    invoke-static {v3}, Lcom/amap/api/col/s/ci;->a([B)Ljava/lang/String;

    move-result-object v3

    .line 136
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v3, "suc"

    .line 137
    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 140
    iget-object v3, p0, Lcom/amap/api/col/s/cn;->d:Landroid/content/Context;

    iget-object v5, v2, Lcom/amap/api/col/s/cl;->a:Ljava/lang/String;

    invoke-static {v3, v5}, Lcom/amap/api/col/s/cj;->f(Landroid/content/Context;Ljava/lang/String;)V

    .line 141
    iget-object v3, p0, Lcom/amap/api/col/s/cn;->d:Landroid/content/Context;

    iget-object v5, v2, Lcom/amap/api/col/s/cl;->b:Ljava/lang/String;

    invoke-static {v3, v5}, Lcom/amap/api/col/s/cj;->g(Landroid/content/Context;Ljava/lang/String;)V

    .line 142
    iget-object v3, p0, Lcom/amap/api/col/s/cn;->d:Landroid/content/Context;

    iget-object v5, v2, Lcom/amap/api/col/s/cl;->c:Ljava/lang/String;

    invoke-static {v3, v5}, Lcom/amap/api/col/s/cj;->h(Landroid/content/Context;Ljava/lang/String;)V

    .line 144
    iget-object v3, p0, Lcom/amap/api/col/s/cn;->d:Landroid/content/Context;

    iget-object v5, v2, Lcom/amap/api/col/s/cl;->d:Ljava/lang/String;

    invoke-static {v3, v5}, Lcom/amap/api/col/s/cj;->i(Landroid/content/Context;Ljava/lang/String;)V

    .line 145
    iget-object v3, p0, Lcom/amap/api/col/s/cn;->d:Landroid/content/Context;

    iget-object v5, v2, Lcom/amap/api/col/s/cl;->e:Ljava/lang/String;

    invoke-static {v3, v5}, Lcom/amap/api/col/s/cj;->j(Landroid/content/Context;Ljava/lang/String;)V

    .line 146
    iget-object v3, p0, Lcom/amap/api/col/s/cn;->d:Landroid/content/Context;

    iget-object v5, v2, Lcom/amap/api/col/s/cl;->f:Ljava/lang/String;

    invoke-static {v3, v5}, Lcom/amap/api/col/s/cj;->k(Landroid/content/Context;Ljava/lang/String;)V

    .line 147
    iget-object v3, p0, Lcom/amap/api/col/s/cn;->d:Landroid/content/Context;

    iget-object v5, v2, Lcom/amap/api/col/s/cl;->g:Ljava/lang/String;

    invoke-static {v3, v5}, Lcom/amap/api/col/s/cj;->l(Landroid/content/Context;Ljava/lang/String;)V

    .line 149
    iget-object v3, p0, Lcom/amap/api/col/s/cn;->d:Landroid/content/Context;

    iget-object v5, v2, Lcom/amap/api/col/s/cl;->i:Ljava/lang/String;

    invoke-static {v3, v5}, Lcom/amap/api/col/s/cj;->b(Landroid/content/Context;Ljava/lang/String;)V

    .line 150
    iget-object v3, p0, Lcom/amap/api/col/s/cn;->d:Landroid/content/Context;

    iget-object v2, v2, Lcom/amap/api/col/s/cl;->h:Ljava/lang/String;

    invoke-static {v3, v2}, Lcom/amap/api/col/s/cj;->m(Landroid/content/Context;Ljava/lang/String;)V

    .line 152
    iget-object v2, p0, Lcom/amap/api/col/s/cn;->d:Landroid/content/Context;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    invoke-static {v2, v5, v6}, Lcom/amap/api/col/s/cj;->a(Landroid/content/Context;J)V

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

    .line 158
    iget-object v4, p0, Lcom/amap/api/col/s/cn;->d:Landroid/content/Context;

    invoke-static {v4, v2}, Lcom/amap/api/col/s/cj;->c(Landroid/content/Context;Ljava/lang/String;)V

    .line 160
    :cond_1
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 161
    iget-object v2, p0, Lcom/amap/api/col/s/cn;->d:Landroid/content/Context;

    invoke-static {v2, v3}, Lcom/amap/api/col/s/cj;->e(Landroid/content/Context;Ljava/lang/String;)V

    .line 163
    :cond_2
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 164
    iget-object v2, p0, Lcom/amap/api/col/s/cn;->d:Landroid/content/Context;

    invoke-static {v2, v0}, Lcom/amap/api/col/s/cj;->d(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 172
    :cond_3
    sput-boolean v1, Lcom/amap/api/col/s/cn;->b:Z

    return-void

    :catchall_0
    sput-boolean v1, Lcom/amap/api/col/s/cn;->b:Z

    return-void
.end method

.method static synthetic b(Lcom/amap/api/col/s/cn;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Lcom/amap/api/col/s/cn;->c()V

    return-void
.end method

.method private c()V
    .locals 7

    const-string v0, ""

    const/4 v1, 0x0

    .line 182
    :try_start_0
    sget-boolean v2, Lcom/amap/api/col/s/cn;->c:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    .line 232
    sput-boolean v1, Lcom/amap/api/col/s/cn;->c:Z

    return-void

    :cond_0
    const/4 v2, 0x1

    .line 185
    :try_start_1
    sput-boolean v2, Lcom/amap/api/col/s/cn;->c:Z

    .line 186
    new-instance v2, Lcom/amap/api/col/s/co;

    iget-object v3, p0, Lcom/amap/api/col/s/cn;->d:Landroid/content/Context;

    invoke-direct {v2, v3}, Lcom/amap/api/col/s/co;-><init>(Landroid/content/Context;)V

    .line 187
    new-instance v3, Lcom/amap/api/col/s/dt;

    invoke-direct {v3}, Lcom/amap/api/col/s/dt;-><init>()V

    .line 188
    invoke-static {v2}, Lcom/amap/api/col/s/dt;->a(Lcom/amap/api/col/s/dz;)Lcom/amap/api/col/s/ea;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 192
    iget-object v3, v3, Lcom/amap/api/col/s/ea;->a:[B

    const-string v4, "YWDR1a2R2WEd0M3RXdHRocg=="

    .line 193
    invoke-static {v4}, Lcom/amap/api/col/s/ci;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    .line 192
    invoke-static {v3, v4}, Lcom/amap/api/col/s/cm;->a([B[B)[B

    move-result-object v3

    .line 194
    invoke-static {v3}, Lcom/amap/api/col/s/ci;->a([B)Ljava/lang/String;

    move-result-object v3

    .line 195
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v3, "suc"

    .line 197
    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 200
    iget-object v3, p0, Lcom/amap/api/col/s/cn;->d:Landroid/content/Context;

    iget-object v5, v2, Lcom/amap/api/col/s/co;->a:Ljava/lang/String;

    invoke-static {v3, v5}, Lcom/amap/api/col/s/cj;->f(Landroid/content/Context;Ljava/lang/String;)V

    .line 201
    iget-object v3, p0, Lcom/amap/api/col/s/cn;->d:Landroid/content/Context;

    iget-object v5, v2, Lcom/amap/api/col/s/co;->b:Ljava/lang/String;

    invoke-static {v3, v5}, Lcom/amap/api/col/s/cj;->g(Landroid/content/Context;Ljava/lang/String;)V

    .line 202
    iget-object v3, p0, Lcom/amap/api/col/s/cn;->d:Landroid/content/Context;

    iget-object v5, v2, Lcom/amap/api/col/s/co;->c:Ljava/lang/String;

    invoke-static {v3, v5}, Lcom/amap/api/col/s/cj;->h(Landroid/content/Context;Ljava/lang/String;)V

    .line 204
    iget-object v3, p0, Lcom/amap/api/col/s/cn;->d:Landroid/content/Context;

    iget-object v5, v2, Lcom/amap/api/col/s/co;->d:Ljava/lang/String;

    invoke-static {v3, v5}, Lcom/amap/api/col/s/cj;->i(Landroid/content/Context;Ljava/lang/String;)V

    .line 205
    iget-object v3, p0, Lcom/amap/api/col/s/cn;->d:Landroid/content/Context;

    iget-object v5, v2, Lcom/amap/api/col/s/co;->e:Ljava/lang/String;

    invoke-static {v3, v5}, Lcom/amap/api/col/s/cj;->j(Landroid/content/Context;Ljava/lang/String;)V

    .line 206
    iget-object v3, p0, Lcom/amap/api/col/s/cn;->d:Landroid/content/Context;

    iget-object v5, v2, Lcom/amap/api/col/s/co;->f:Ljava/lang/String;

    invoke-static {v3, v5}, Lcom/amap/api/col/s/cj;->k(Landroid/content/Context;Ljava/lang/String;)V

    .line 207
    iget-object v3, p0, Lcom/amap/api/col/s/cn;->d:Landroid/content/Context;

    iget-object v5, v2, Lcom/amap/api/col/s/co;->g:Ljava/lang/String;

    invoke-static {v3, v5}, Lcom/amap/api/col/s/cj;->l(Landroid/content/Context;Ljava/lang/String;)V

    .line 209
    iget-object v3, p0, Lcom/amap/api/col/s/cn;->d:Landroid/content/Context;

    iget-object v5, v2, Lcom/amap/api/col/s/co;->i:Ljava/lang/String;

    invoke-static {v3, v5}, Lcom/amap/api/col/s/cj;->b(Landroid/content/Context;Ljava/lang/String;)V

    .line 210
    iget-object v3, p0, Lcom/amap/api/col/s/cn;->d:Landroid/content/Context;

    iget-object v2, v2, Lcom/amap/api/col/s/co;->h:Ljava/lang/String;

    invoke-static {v3, v2}, Lcom/amap/api/col/s/cj;->m(Landroid/content/Context;Ljava/lang/String;)V

    .line 212
    iget-object v2, p0, Lcom/amap/api/col/s/cn;->d:Landroid/content/Context;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    invoke-static {v2, v5, v6}, Lcom/amap/api/col/s/cj;->a(Landroid/content/Context;J)V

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

    .line 218
    iget-object v4, p0, Lcom/amap/api/col/s/cn;->d:Landroid/content/Context;

    invoke-static {v4, v2}, Lcom/amap/api/col/s/cj;->c(Landroid/content/Context;Ljava/lang/String;)V

    .line 220
    :cond_1
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 221
    iget-object v2, p0, Lcom/amap/api/col/s/cn;->d:Landroid/content/Context;

    invoke-static {v2, v3}, Lcom/amap/api/col/s/cj;->e(Landroid/content/Context;Ljava/lang/String;)V

    .line 223
    :cond_2
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 224
    iget-object v2, p0, Lcom/amap/api/col/s/cn;->d:Landroid/content/Context;

    invoke-static {v2, v0}, Lcom/amap/api/col/s/cj;->d(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 232
    :cond_3
    sput-boolean v1, Lcom/amap/api/col/s/cn;->c:Z

    return-void

    :catchall_0
    sput-boolean v1, Lcom/amap/api/col/s/cn;->c:Z

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .locals 6

    const-string v0, ""

    .line 52
    :try_start_0
    sget-boolean v1, Lcom/amap/api/col/s/ck;->d:Z

    if-eqz v1, :cond_1

    .line 53
    iget-object v1, p0, Lcom/amap/api/col/s/cn;->d:Landroid/content/Context;

    invoke-static {v1}, Lcom/amap/api/col/s/cj;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 54
    iget-object v1, p0, Lcom/amap/api/col/s/cn;->d:Landroid/content/Context;

    invoke-static {v1}, Lcom/amap/api/col/s/cj;->d(Landroid/content/Context;)J

    move-result-wide v1

    .line 55
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    .line 57
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 1100
    invoke-static {}, Lcom/amap/api/col/s/ex;->a()Lcom/amap/api/col/s/ex;

    move-result-object v1

    new-instance v2, Lcom/amap/api/col/s/cn$1;

    invoke-direct {v2, p0}, Lcom/amap/api/col/s/cn$1;-><init>(Lcom/amap/api/col/s/cn;)V

    invoke-virtual {v1, v2}, Lcom/amap/api/col/s/ex;->b(Lcom/amap/api/col/s/ey;)V

    goto :goto_0

    :cond_0
    sub-long/2addr v3, v1

    .line 60
    sget-wide v1, Lcom/amap/api/col/s/ck;->b:J

    cmp-long v5, v3, v1

    if-lez v5, :cond_1

    .line 1111
    invoke-static {}, Lcom/amap/api/col/s/ex;->a()Lcom/amap/api/col/s/ex;

    move-result-object v1

    new-instance v2, Lcom/amap/api/col/s/cn$2;

    invoke-direct {v2, p0}, Lcom/amap/api/col/s/cn$2;-><init>(Lcom/amap/api/col/s/cn;)V

    invoke-virtual {v1, v2}, Lcom/amap/api/col/s/ex;->b(Lcom/amap/api/col/s/ey;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    :goto_0
    return-object v0
.end method

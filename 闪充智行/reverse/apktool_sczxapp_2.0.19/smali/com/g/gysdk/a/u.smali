.class abstract Lcom/g/gysdk/a/u;
.super Ljava/lang/Object;


# static fields
.field private static final h:Ljava/util/concurrent/atomic/AtomicInteger;


# instance fields
.field protected final a:Lcom/g/gysdk/a/ax;

.field protected final b:Ljava/lang/String;

.field protected c:Ljava/lang/String;

.field protected final d:J

.field protected e:Lcom/g/gysdk/GyErrorCode;

.field protected f:Ljava/lang/String;

.field protected g:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lcom/g/gysdk/a/u;->h:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method constructor <init>(Lcom/g/gysdk/a/ax;Ljava/lang/String;J)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lcom/g/gysdk/GyErrorCode;->UNKNOWN_ERROR:Lcom/g/gysdk/GyErrorCode;

    iput-object v0, p0, Lcom/g/gysdk/a/u;->e:Lcom/g/gysdk/GyErrorCode;

    iput-object p1, p0, Lcom/g/gysdk/a/u;->a:Lcom/g/gysdk/a/ax;

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    const-string p2, "null"

    :goto_0
    iput-object p2, p0, Lcom/g/gysdk/a/u;->b:Ljava/lang/String;

    invoke-static {}, Lcom/g/gysdk/a/u;->i()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/g/gysdk/a/u;->c:Ljava/lang/String;

    const-wide/16 p1, 0x0

    cmp-long v0, p3, p1

    if-lez v0, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    sub-long/2addr p1, p3

    iput-wide p1, p0, Lcom/g/gysdk/a/u;->d:J

    return-void

    :cond_1
    iput-wide p1, p0, Lcom/g/gysdk/a/u;->d:J

    return-void
.end method

.method private static i()Ljava/lang/String;
    .locals 4

    :try_start_0
    const-string v0, "MD5"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/g/gysdk/a/d;->h:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/g/gysdk/a/u;->h:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/util/concurrent/atomic/AtomicInteger;->addAndGet(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-static {v0, v1}, Lcom/getui/gtc/base/crypt/CryptTools;->digestToHexString(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    invoke-static {v0}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/Throwable;)V

    const-string v0, ""

    return-object v0
.end method


# virtual methods
.method public a()J
    .locals 2

    iget-wide v0, p0, Lcom/g/gysdk/a/u;->d:J

    return-wide v0
.end method

.method public a(J)V
    .locals 0

    iput-wide p1, p0, Lcom/g/gysdk/a/u;->g:J

    return-void
.end method

.method public a(Lcom/g/gysdk/GyErrorCode;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/a/u;->e:Lcom/g/gysdk/GyErrorCode;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/a/u;->f:Ljava/lang/String;

    return-void
.end method

.method public b()Z
    .locals 2

    iget-object v0, p0, Lcom/g/gysdk/a/u;->e:Lcom/g/gysdk/GyErrorCode;

    sget-object v1, Lcom/g/gysdk/GyErrorCode;->SUCCESS:Lcom/g/gysdk/GyErrorCode;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public c()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/u;->f:Ljava/lang/String;

    return-object v0
.end method

.method public d()J
    .locals 2

    iget-wide v0, p0, Lcom/g/gysdk/a/u;->g:J

    return-wide v0
.end method

.method public e()Lcom/g/gysdk/a/ax;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/u;->a:Lcom/g/gysdk/a/ax;

    return-object v0
.end method

.method public f()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/u;->c:Ljava/lang/String;

    return-object v0
.end method

.method public g()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/u;->b:Ljava/lang/String;

    return-object v0
.end method

.method protected h()Lorg/json/JSONObject;
    .locals 4

    const-string v0, "metadata"

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p0}, Lcom/g/gysdk/a/u;->b()Z

    move-result v2

    if-nez v2, :cond_0

    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    iget-object v3, p0, Lcom/g/gysdk/a/u;->b:Ljava/lang/String;

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :try_start_1
    iget-object v2, p0, Lcom/g/gysdk/a/u;->b:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    invoke-static {v0}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    :try_start_2
    const-string v0, "process_id"

    iget-object v2, p0, Lcom/g/gysdk/a/u;->c:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "operatorType"

    iget-object v2, p0, Lcom/g/gysdk/a/u;->a:Lcom/g/gysdk/a/ax;

    iget v2, v2, Lcom/g/gysdk/a/ax;->g:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "clienttype"

    const-string v2, "1"

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    invoke-static {v0}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/Throwable;)V

    :goto_1
    return-object v1
.end method

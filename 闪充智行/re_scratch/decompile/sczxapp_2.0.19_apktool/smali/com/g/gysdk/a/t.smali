.class public Lcom/g/gysdk/a/t;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/g/gysdk/a/t$a;
    }
.end annotation


# static fields
.field public static a:Z = false

.field static b:Z = false


# instance fields
.field private final c:Lcom/g/gysdk/a/o;

.field private final d:Lcom/g/gysdk/a/o;

.field private final e:Lcom/g/gysdk/a/o;

.field private volatile f:Lcom/g/gysdk/a/ae$a;

.field private volatile g:Lcom/g/gysdk/a/ae$a;

.field private volatile h:Lcom/g/gysdk/a/ae$a;

.field private i:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/g/gysdk/a/t;->i:Z

    new-instance v0, Lcom/g/gysdk/a/q;

    invoke-direct {v0}, Lcom/g/gysdk/a/q;-><init>()V

    iput-object v0, p0, Lcom/g/gysdk/a/t;->c:Lcom/g/gysdk/a/o;

    new-instance v0, Lcom/g/gysdk/a/p;

    invoke-direct {v0}, Lcom/g/gysdk/a/p;-><init>()V

    iput-object v0, p0, Lcom/g/gysdk/a/t;->e:Lcom/g/gysdk/a/o;

    new-instance v0, Lcom/g/gysdk/a/r;

    invoke-direct {v0}, Lcom/g/gysdk/a/r;-><init>()V

    iput-object v0, p0, Lcom/g/gysdk/a/t;->d:Lcom/g/gysdk/a/o;

    return-void
.end method

.method synthetic constructor <init>(Lcom/g/gysdk/a/t$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/g/gysdk/a/t;-><init>()V

    return-void
.end method

.method static synthetic a(JJ)J
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/g/gysdk/a/t;->b(JJ)J

    move-result-wide p0

    return-wide p0
.end method

.method private a(I)Lcom/g/gysdk/a/o;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/util/AndroidException;
        }
    .end annotation

    invoke-static {p1}, Lcom/g/gysdk/a/aw;->a(I)Lcom/g/gysdk/a/ax;

    move-result-object p1

    sget-object v0, Lcom/g/gysdk/a/t$6;->a:[I

    invoke-virtual {p1}, Lcom/g/gysdk/a/ax;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/g/gysdk/a/t;->d:Lcom/g/gysdk/a/o;

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/g/gysdk/a/t;->e:Lcom/g/gysdk/a/o;

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/g/gysdk/a/t;->c:Lcom/g/gysdk/a/o;

    :goto_0
    if-eqz v0, :cond_3

    return-object v0

    :cond_3
    new-instance v0, Landroid/util/AndroidException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "unSupport operator:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lcom/g/gysdk/a/ax;->f:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Landroid/util/AndroidException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static a()Lcom/g/gysdk/a/t;
    .locals 1

    invoke-static {}, Lcom/g/gysdk/a/t$a;->a()Lcom/g/gysdk/a/t;

    move-result-object v0

    return-object v0
.end method

.method private static a(Ljava/lang/Throwable;Lcom/g/gysdk/GyCode;Ljava/lang/String;)Lcom/g/gysdk/b;
    .locals 2

    sget-object v0, Lcom/g/gysdk/GyErrorCode;->UNSUPPORT_OPERATOR:Lcom/g/gysdk/GyErrorCode;

    sget-object v1, Lcom/g/gysdk/a/d;->b:Landroid/content/Context;

    invoke-static {v1}, Lcom/g/gysdk/a/aw;->c(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v0, Lcom/g/gysdk/GyErrorCode;->NO_SIM_CARD:Lcom/g/gysdk/GyErrorCode;

    :cond_0
    new-instance v1, Lcom/g/gysdk/b;

    invoke-static {p0}, Lcom/g/gysdk/a/ar;->a(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p1, v0, p0}, Lcom/g/gysdk/b;-><init>(Lcom/g/gysdk/GyCode;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;)V

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_1

    const-string p0, ""

    invoke-virtual {v1, p2, p0}, Lcom/g/gysdk/b;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/g/gysdk/b;

    :cond_1
    return-object v1
.end method

.method private a(Lcom/g/gysdk/a/o;)V
    .locals 1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/g/gysdk/a/o;->c()I

    move-result v0

    if-eqz v0, :cond_1

    :goto_0
    return-void

    :cond_1
    instance-of v0, p1, Lcom/g/gysdk/a/q;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/g/gysdk/a/t;->f:Lcom/g/gysdk/a/ae$a;

    goto :goto_1

    :cond_2
    instance-of v0, p1, Lcom/g/gysdk/a/r;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/g/gysdk/a/t;->g:Lcom/g/gysdk/a/ae$a;

    goto :goto_1

    :cond_3
    instance-of v0, p1, Lcom/g/gysdk/a/p;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/g/gysdk/a/t;->h:Lcom/g/gysdk/a/ae$a;

    goto :goto_1

    :cond_4
    const/4 v0, 0x0

    :goto_1
    if-nez v0, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/g/gysdk/a/o;->d()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " with key=null"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/g/gysdk/a/ap;->c(Ljava/lang/String;)V

    return-void

    :cond_5
    invoke-virtual {p1, v0}, Lcom/g/gysdk/a/o;->a(Lcom/g/gysdk/a/ae$a;)V

    return-void
.end method

.method private static b(JJ)J
    .locals 3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    cmp-long v2, p0, v0

    if-lez v2, :cond_0

    move-wide p0, v0

    :cond_0
    sub-long/2addr v0, p0

    sub-long/2addr p2, v0

    const-wide/16 p0, 0x0

    cmp-long v0, p2, p0

    if-gez v0, :cond_1

    const-wide/16 p0, 0x1388

    return-wide p0

    :cond_1
    return-wide p2
.end method


# virtual methods
.method public a(JILcom/g/gysdk/a/s;)V
    .locals 3

    const/4 v0, -0x1

    :try_start_0
    invoke-direct {p0, v0}, Lcom/g/gysdk/a/t;->a(I)Lcom/g/gysdk/a/o;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/g/gysdk/a/t;->a(Lcom/g/gysdk/a/o;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    int-to-long v1, p3

    invoke-static {p1, p2, v1, v2}, Lcom/g/gysdk/a/t;->b(JJ)J

    move-result-wide p1

    const-string v1, "operator_preLogin"

    invoke-static {v1, p1, p2}, Lcom/g/gysdk/a/as;->a(Ljava/lang/String;J)Lcom/g/gysdk/a/as$a;

    move-result-object p1

    invoke-virtual {v0}, Lcom/g/gysdk/a/o;->d()Ljava/lang/String;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/g/gysdk/a/as$a;->a([Ljava/lang/String;)Lcom/g/gysdk/a/as$a;

    move-result-object p1

    new-instance p2, Lcom/g/gysdk/a/t$1;

    invoke-direct {p2, p0, v0, p3, p4}, Lcom/g/gysdk/a/t$1;-><init>(Lcom/g/gysdk/a/t;Lcom/g/gysdk/a/o;ILcom/g/gysdk/a/s;)V

    invoke-virtual {p1, p2}, Lcom/g/gysdk/a/as$a;->a(Lcom/g/gysdk/a/as$b;)V

    return-void

    :catchall_0
    move-exception p1

    sget-object p2, Lcom/g/gysdk/GyCode;->PRELOGIN_ERROR:Lcom/g/gysdk/GyCode;

    const-string p3, "preLogin"

    invoke-static {p1, p2, p3}, Lcom/g/gysdk/a/t;->a(Ljava/lang/Throwable;Lcom/g/gysdk/GyCode;Ljava/lang/String;)Lcom/g/gysdk/b;

    move-result-object p1

    invoke-interface {p4, p1}, Lcom/g/gysdk/a/s;->a(Lcom/g/gysdk/b;)V

    return-void
.end method

.method public a(Lcom/g/gysdk/GyConfig;)V
    .locals 1

    invoke-virtual {p1}, Lcom/g/gysdk/GyConfig;->preLoginUseCache()Z

    move-result v0

    sput-boolean v0, Lcom/g/gysdk/a/t;->b:Z

    invoke-virtual {p1}, Lcom/g/gysdk/GyConfig;->eLoginDebug()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/g/gysdk/a/t;->a(Z)V

    return-void
.end method

.method public a(Ljava/lang/String;JILcom/g/gysdk/a/s;)V
    .locals 7

    const/4 v0, -0x1

    :try_start_0
    invoke-direct {p0, v0}, Lcom/g/gysdk/a/t;->a(I)Lcom/g/gysdk/a/o;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/g/gysdk/a/t;->a(Lcom/g/gysdk/a/o;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    int-to-long v0, p4

    invoke-static {p2, p3, v0, v1}, Lcom/g/gysdk/a/t;->b(JJ)J

    move-result-wide p2

    const-string v0, "operator_preVerify"

    invoke-static {v0, p2, p3}, Lcom/g/gysdk/a/as;->a(Ljava/lang/String;J)Lcom/g/gysdk/a/as$a;

    move-result-object p2

    invoke-virtual {v3}, Lcom/g/gysdk/a/o;->d()Ljava/lang/String;

    move-result-object p3

    filled-new-array {p3}, [Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/g/gysdk/a/as$a;->a([Ljava/lang/String;)Lcom/g/gysdk/a/as$a;

    move-result-object p2

    new-instance v1, Lcom/g/gysdk/a/t$3;

    move-object v2, p0

    move-object v4, p1

    move v5, p4

    move-object v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/g/gysdk/a/t$3;-><init>(Lcom/g/gysdk/a/t;Lcom/g/gysdk/a/o;Ljava/lang/String;ILcom/g/gysdk/a/s;)V

    invoke-virtual {p2, v1}, Lcom/g/gysdk/a/as$a;->a(Lcom/g/gysdk/a/as$b;)V

    return-void

    :catchall_0
    move-exception v0

    move-object v6, p5

    move-object p1, v0

    sget-object p2, Lcom/g/gysdk/GyCode;->PREVERIFY_ERROR:Lcom/g/gysdk/GyCode;

    const-string p3, "getAccessCode"

    invoke-static {p1, p2, p3}, Lcom/g/gysdk/a/t;->a(Ljava/lang/Throwable;Lcom/g/gysdk/GyCode;Ljava/lang/String;)Lcom/g/gysdk/b;

    move-result-object p1

    invoke-interface {v6, p1}, Lcom/g/gysdk/a/s;->a(Lcom/g/gysdk/b;)V

    return-void
.end method

.method public a(Ljava/lang/String;JLcom/g/gysdk/a/ae$a;Lcom/g/gysdk/a/ae$a;Lcom/g/gysdk/a/ae$a;)V
    .locals 4

    const-string v0, "ELogin saveKey, ctKey:"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ELogin saveKey from "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/g/gysdk/a/ap;->a(Ljava/lang/String;)V

    iget-boolean p1, p0, Lcom/g/gysdk/a/t;->i:Z

    if-eqz p1, :cond_0

    const-string p1, "ELogin saveKey ignored, because already invoked"

    invoke-static {p1}, Lcom/g/gysdk/a/ap;->a(Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/g/gysdk/a/t;->i:Z

    iput-object p4, p0, Lcom/g/gysdk/a/t;->f:Lcom/g/gysdk/a/ae$a;

    iput-object p5, p0, Lcom/g/gysdk/a/t;->h:Lcom/g/gysdk/a/ae$a;

    iput-object p6, p0, Lcom/g/gysdk/a/t;->g:Lcom/g/gysdk/a/ae$a;

    const/4 p1, -0x1

    :try_start_0
    invoke-direct {p0, p1}, Lcom/g/gysdk/a/t;->a(I)Lcom/g/gysdk/a/o;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/g/gysdk/a/t;->a(Lcom/g/gysdk/a/o;)V
    :try_end_0
    .catch Landroid/util/AndroidException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-static {p1}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/Throwable;)V

    :goto_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    :try_start_1
    const-string v1, "0"

    sget-object v2, Lcom/g/gysdk/a/d;->e:Ljava/lang/String;

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "i"

    const-wide/16 v2, 0x3e8

    mul-long p2, p2, v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    add-long/2addr p2, v2

    invoke-virtual {p1, v1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    if-eqz p4, :cond_1

    const-string p2, "a"

    iget-object p3, p4, Lcom/g/gysdk/a/ae$a;->first:Ljava/lang/Object;

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "b"

    iget-object p3, p4, Lcom/g/gysdk/a/ae$a;->second:Ljava/lang/Object;

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "a1"

    iget-object p3, p4, Lcom/g/gysdk/a/ae$a;->b:Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1
    if-eqz p5, :cond_2

    const-string p2, "c"

    iget-object p3, p5, Lcom/g/gysdk/a/ae$a;->first:Ljava/lang/Object;

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "d"

    iget-object p3, p5, Lcom/g/gysdk/a/ae$a;->second:Ljava/lang/Object;

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "c1"

    iget-object p3, p5, Lcom/g/gysdk/a/ae$a;->b:Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_2
    if-eqz p6, :cond_3

    const-string p2, "g"

    iget-object p3, p6, Lcom/g/gysdk/a/ae$a;->first:Ljava/lang/Object;

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "h"

    iget-object p3, p6, Lcom/g/gysdk/a/ae$a;->second:Ljava/lang/Object;

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "g1"

    iget-object p3, p6, Lcom/g/gysdk/a/ae$a;->b:Ljava/lang/String;

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_3
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p3, " cu2Key:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p3, " cmKey:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/g/gysdk/a/ap;->a(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p2

    const-string p3, "ELogin saveKey new json error"

    invoke-static {p3, p2}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_1
    invoke-static {}, Lcom/g/gysdk/a/h;->a()Lcom/g/gysdk/a/i;

    move-result-object p2

    const/4 p3, 0x2

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p3, p1}, Lcom/g/gysdk/a/i;->a(ILjava/lang/String;)Z

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJILcom/g/gysdk/a/s;)V
    .locals 2

    :try_start_0
    invoke-direct {p0, p4}, Lcom/g/gysdk/a/t;->a(I)Lcom/g/gysdk/a/o;

    move-result-object p4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    int-to-long v0, p7

    invoke-static {p5, p6, v0, v1}, Lcom/g/gysdk/a/t;->b(JJ)J

    move-result-wide p5

    const-string v0, "verity_wait_register"

    invoke-static {v0, p5, p6}, Lcom/g/gysdk/a/as;->a(Ljava/lang/String;J)Lcom/g/gysdk/a/as$a;

    move-result-object p5

    const-string p6, "register"

    filled-new-array {p6}, [Ljava/lang/String;

    move-result-object p6

    invoke-virtual {p5, p6}, Lcom/g/gysdk/a/as$a;->a([Ljava/lang/String;)Lcom/g/gysdk/a/as$a;

    move-result-object v0

    move-object p6, p3

    move-object p3, p4

    move-object p4, p1

    new-instance p1, Lcom/g/gysdk/a/t$4;

    move-object p5, p2

    move-object p2, p0

    invoke-direct/range {p1 .. p8}, Lcom/g/gysdk/a/t$4;-><init>(Lcom/g/gysdk/a/t;Lcom/g/gysdk/a/o;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILcom/g/gysdk/a/s;)V

    invoke-virtual {v0, p1}, Lcom/g/gysdk/a/as$a;->a(Lcom/g/gysdk/a/as$b;)V

    return-void

    :catchall_0
    move-exception v0

    move-object p1, v0

    sget-object p2, Lcom/g/gysdk/GyCode;->VERIFY_ERROR:Lcom/g/gysdk/GyCode;

    const/4 p3, 0x0

    invoke-static {p1, p2, p3}, Lcom/g/gysdk/a/t;->a(Ljava/lang/Throwable;Lcom/g/gysdk/GyCode;Ljava/lang/String;)Lcom/g/gysdk/b;

    move-result-object p1

    invoke-interface {p8, p1}, Lcom/g/gysdk/a/s;->a(Lcom/g/gysdk/b;)V

    return-void
.end method

.method public a(Z)V
    .locals 1

    sput-boolean p1, Lcom/g/gysdk/a/t;->a:Z

    iget-object v0, p0, Lcom/g/gysdk/a/t;->c:Lcom/g/gysdk/a/o;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/g/gysdk/a/o;->a(Z)V

    :cond_0
    iget-object v0, p0, Lcom/g/gysdk/a/t;->e:Lcom/g/gysdk/a/o;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Lcom/g/gysdk/a/o;->a(Z)V

    :cond_1
    iget-object v0, p0, Lcom/g/gysdk/a/t;->d:Lcom/g/gysdk/a/o;

    if-eqz v0, :cond_2

    invoke-virtual {v0, p1}, Lcom/g/gysdk/a/o;->a(Z)V

    :cond_2
    return-void
.end method

.method public b()Ljava/lang/String;
    .locals 1

    const/4 v0, -0x2

    :try_start_0
    invoke-direct {p0, v0}, Lcom/g/gysdk/a/t;->a(I)Lcom/g/gysdk/a/o;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/a/o;->a()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public b(JILcom/g/gysdk/a/s;)V
    .locals 9

    invoke-virtual {p0}, Lcom/g/gysdk/a/t;->e()Z

    move-result v0

    const-string v1, ""

    const-string v2, "eLogin"

    if-nez v0, :cond_0

    new-instance p1, Lcom/g/gysdk/b;

    sget-object p2, Lcom/g/gysdk/GyCode;->LOGIN_ERROR:Lcom/g/gysdk/GyCode;

    sget-object p3, Lcom/g/gysdk/GyErrorCode;->INVALID_PRELOGIN:Lcom/g/gysdk/GyErrorCode;

    const-string v0, "\u9884\u767b\u5f55\u65e0\u6548"

    invoke-direct {p1, p2, p3, v0}, Lcom/g/gysdk/b;-><init>(Lcom/g/gysdk/GyCode;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;)V

    invoke-virtual {p1, v2, v1}, Lcom/g/gysdk/b;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/g/gysdk/b;

    move-result-object p1

    invoke-interface {p4, p1}, Lcom/g/gysdk/a/s;->a(Lcom/g/gysdk/b;)V

    return-void

    :cond_0
    const/4 v0, -0x2

    :try_start_0
    invoke-direct {p0, v0}, Lcom/g/gysdk/a/t;->a(I)Lcom/g/gysdk/a/o;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/a/o;->e()Lcom/g/gysdk/a/w;

    move-result-object v3

    if-nez v3, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v3}, Lcom/g/gysdk/a/w;->i()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    move-object v8, v1

    new-instance v2, Lcom/g/gysdk/a/t$2;

    move-object v3, p0

    move-wide v5, p1

    move v7, p3

    move-object v4, p4

    invoke-direct/range {v2 .. v8}, Lcom/g/gysdk/a/t$2;-><init>(Lcom/g/gysdk/a/t;Lcom/g/gysdk/a/s;JILjava/lang/String;)V

    invoke-virtual {v0, v7, v2}, Lcom/g/gysdk/a/o;->a(ILcom/g/gysdk/a/o$a;)V

    return-void

    :catchall_0
    move-exception v0

    move-object v4, p4

    move-object p1, v0

    sget-object p2, Lcom/g/gysdk/GyCode;->LOGIN_ERROR:Lcom/g/gysdk/GyCode;

    invoke-static {p1, p2, v2}, Lcom/g/gysdk/a/t;->a(Ljava/lang/Throwable;Lcom/g/gysdk/GyCode;Ljava/lang/String;)Lcom/g/gysdk/b;

    move-result-object p1

    invoke-interface {v4, p1}, Lcom/g/gysdk/a/s;->a(Lcom/g/gysdk/b;)V

    return-void
.end method

.method public b(Z)Z
    .locals 0

    if-eqz p1, :cond_0

    const/4 p1, -0x1

    goto :goto_0

    :cond_0
    const/4 p1, -0x2

    :goto_0
    :try_start_0
    invoke-direct {p0, p1}, Lcom/g/gysdk/a/t;->a(I)Lcom/g/gysdk/a/o;

    move-result-object p1

    invoke-virtual {p1}, Lcom/g/gysdk/a/o;->f()Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/g/gysdk/a/ap;->a(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return p1
.end method

.method public c()V
    .locals 2

    sget-object v0, Lcom/g/gysdk/a/aq$b;->c:Lcom/g/gysdk/a/aq$b;

    new-instance v1, Lcom/g/gysdk/a/t$5;

    invoke-direct {v1, p0}, Lcom/g/gysdk/a/t$5;-><init>(Lcom/g/gysdk/a/t;)V

    invoke-static {v0, v1}, Lcom/g/gysdk/a/aq;->a(Lcom/g/gysdk/a/aq$b;Ljava/lang/Runnable;)V

    return-void
.end method

.method public d()V
    .locals 10

    const-string v0, "ELogin cache keys validTime = "

    sget-boolean v1, Lcom/g/gysdk/a/d;->j:Z

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/g/gysdk/a/h;->a()Lcom/g/gysdk/a/i;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lcom/g/gysdk/a/i;->a(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const-string v1, ""

    :goto_0
    :try_start_0
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "0"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v3, Lcom/g/gysdk/a/d;->e:Ljava/lang/String;

    invoke-static {v1, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "i"

    const-wide/16 v3, -0x1

    invoke-virtual {v2, v1, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5

    cmp-long v1, v5, v3

    if-nez v1, :cond_1

    const-string v0, "ELogin not find parameterCacheTtl from db, ignored cache keys"

    invoke-static {v0}, Lcom/g/gysdk/a/ap;->c(Ljava/lang/String;)V

    return-void

    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v5, v3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/g/gysdk/a/ap;->c(Ljava/lang/String;)V

    const-wide/16 v0, 0x0

    cmp-long v3, v5, v0

    if-gtz v3, :cond_2

    return-void

    :cond_2
    const-string v0, "a"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "a1"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "b"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "c"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "c1"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "d"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "g"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "g1"

    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "h"

    invoke-virtual {v2, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v3, v1}, Lcom/g/gysdk/a/ae$a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/g/gysdk/a/ae$a;

    move-result-object v0

    iput-object v0, p0, Lcom/g/gysdk/a/t;->f:Lcom/g/gysdk/a/ae$a;

    invoke-static {v4, v6, v5}, Lcom/g/gysdk/a/ae$a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/g/gysdk/a/ae$a;

    move-result-object v0

    iput-object v0, p0, Lcom/g/gysdk/a/t;->h:Lcom/g/gysdk/a/ae$a;

    invoke-static {v7, v2, v8}, Lcom/g/gysdk/a/ae$a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/g/gysdk/a/ae$a;

    move-result-object v0

    iput-object v0, p0, Lcom/g/gysdk/a/t;->g:Lcom/g/gysdk/a/ae$a;

    goto :goto_1

    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "not to init eLogin, gy appId changed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4
    :goto_1
    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lcom/g/gysdk/a/t;->a(I)Lcom/g/gysdk/a/o;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/g/gysdk/a/t;->a(Lcom/g/gysdk/a/o;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "ELogin init error"

    invoke-static {v1, v0}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public e()Z
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/g/gysdk/a/t;->b(Z)Z

    move-result v0

    return v0
.end method

.method public f()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/g/gysdk/a/d$a;->a:Lcom/g/gysdk/a/d$a;

    invoke-static {v0}, Lcom/g/gysdk/a/d;->a(Lcom/g/gysdk/a/d$a;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "proc***id"

    return-object v0

    :cond_0
    const/4 v0, -0x2

    :try_start_0
    invoke-direct {p0, v0}, Lcom/g/gysdk/a/t;->a(I)Lcom/g/gysdk/a/o;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/a/o;->e()Lcom/g/gysdk/a/w;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/a/w;->f()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    invoke-static {v0}, Lcom/g/gysdk/a/ap;->a(Ljava/lang/Throwable;)V

    const-string v0, ""

    return-object v0
.end method

.method public g()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/g/gysdk/a/d$a;->a:Lcom/g/gysdk/a/d$a;

    invoke-static {v0}, Lcom/g/gysdk/a/d;->a(Lcom/g/gysdk/a/d$a;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "888***999"

    return-object v0

    :cond_0
    const/4 v0, -0x2

    :try_start_0
    invoke-direct {p0, v0}, Lcom/g/gysdk/a/t;->a(I)Lcom/g/gysdk/a/o;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/a/o;->e()Lcom/g/gysdk/a/w;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/a/w;->i()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    invoke-static {v0}, Lcom/g/gysdk/a/ap;->a(Ljava/lang/Throwable;)V

    const-string v0, ""

    return-object v0
.end method

.method public h()Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/g/gysdk/a/d$a;->a:Lcom/g/gysdk/a/d$a;

    invoke-static {v0}, Lcom/g/gysdk/a/d;->a(Lcom/g/gysdk/a/d$a;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "DEBUG_UI\u670d\u52a1"

    return-object v0

    :cond_0
    sget-object v0, Lcom/g/gysdk/a/t$6;->a:[I

    const/4 v1, -0x2

    invoke-static {v1}, Lcom/g/gysdk/a/aw;->a(I)Lcom/g/gysdk/a/ax;

    move-result-object v1

    invoke-virtual {v1}, Lcom/g/gysdk/a/ax;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const-string v0, "Unknown\u670d\u52a1"

    return-object v0

    :cond_1
    const-string v0, "\u8ba4\u8bc1\u670d\u52a1\u7531\u8054\u901a\u7edf\u4e00\u8ba4\u8bc1\u63d0\u4f9b"

    return-object v0

    :cond_2
    const-string v0, "\u4e2d\u56fd\u79fb\u52a8\u63d0\u4f9b\u8ba4\u8bc1\u670d\u52a1"

    return-object v0

    :cond_3
    const-string v0, "\u5929\u7ffc\u8d26\u53f7\u63d0\u4f9b\u8ba4\u8bc1\u670d\u52a1"

    return-object v0
.end method

.method public i()[Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/g/gysdk/a/d$a;->a:Lcom/g/gysdk/a/d$a;

    invoke-static {v0}, Lcom/g/gysdk/a/d;->a(Lcom/g/gysdk/a/d$a;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "DEBUG_UI\u6761\u6b3e"

    const-string v1, "https://www.getui.com/verification"

    :goto_0
    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    sget-object v0, Lcom/g/gysdk/a/t$6;->a:[I

    const/4 v1, -0x2

    invoke-static {v1}, Lcom/g/gysdk/a/aw;->a(I)Lcom/g/gysdk/a/ax;

    move-result-object v1

    invoke-virtual {v1}, Lcom/g/gysdk/a/ax;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const-string v0, "Unknown\u6761\u6b3e"

    const-string v1, "https://unknown"

    goto :goto_0

    :cond_1
    const-string v0, "\u8054\u901a\u7edf\u4e00\u8ba4\u8bc1\u670d\u52a1\u6761\u6b3e"

    const-string v1, "https://msv6.wosms.cn/html/oauth/protocol2.html"

    goto :goto_0

    :cond_2
    const-string v0, "\u4e2d\u56fd\u79fb\u52a8\u8ba4\u8bc1\u670d\u52a1\u6761\u6b3e"

    const-string v1, "https://wap.cmpassport.com/resources/html/contract.html"

    goto :goto_0

    :cond_3
    const-string v0, "\u5929\u7ffc\u8d26\u53f7\u670d\u52a1\u4e0e\u9690\u79c1\u534f\u8bae"

    const-string v1, "https://e.189.cn/sdk/agreement/detail.do?hidetop=true"

    goto :goto_0
.end method

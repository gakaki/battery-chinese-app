.class public Lcom/g/gysdk/a/e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/g/gysdk/a/e$a;
    }
.end annotation


# static fields
.field private static final a:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static b:Z

.field private static volatile c:Lcom/g/gysdk/b;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lcom/g/gysdk/a/e;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    sput-boolean v1, Lcom/g/gysdk/a/e;->b:Z

    return-void
.end method

.method public static a()Lcom/g/gysdk/b;
    .locals 1

    sget-object v0, Lcom/g/gysdk/a/e;->c:Lcom/g/gysdk/b;

    return-object v0
.end method

.method static synthetic a(Lcom/g/gysdk/b;)Lcom/g/gysdk/b;
    .locals 0

    sput-object p0, Lcom/g/gysdk/a/e;->c:Lcom/g/gysdk/b;

    return-object p0
.end method

.method static synthetic a(Z)Lcom/g/gysdk/b;
    .locals 0

    invoke-static {p0}, Lcom/g/gysdk/a/e;->b(Z)Lcom/g/gysdk/b;

    move-result-object p0

    return-object p0
.end method

.method private static a(Lcom/g/gysdk/a/ae$c;Z)V
    .locals 10

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const/4 v2, 0x1

    :try_start_0
    const-string v0, "a"

    sget-object v3, Lcom/g/gysdk/a/d;->e:Ljava/lang/String;

    invoke-virtual {v1, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "b"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v1, v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    const-string v0, "c"

    sget-object v3, Lcom/g/gysdk/a/d;->g:Ljava/lang/String;

    invoke-virtual {v1, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "d"

    invoke-virtual {p0}, Lcom/g/gysdk/a/ae$c;->a()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v0, "e"

    sget-boolean v3, Lcom/g/gysdk/a/e;->b:Z

    if-nez v3, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    invoke-virtual {v1, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    sget-object p1, Lcom/g/gysdk/a/d;->h:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lcom/g/gysdk/a/ae$c;->a()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/g/gysdk/a/d;->h:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object p1, v0

    invoke-static {p1}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    invoke-static {}, Lcom/g/gysdk/a/h;->a()Lcom/g/gysdk/a/i;

    move-result-object p1

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v2, v0}, Lcom/g/gysdk/a/i;->a(ILjava/lang/String;)Z

    invoke-static {}, Lcom/g/gysdk/a/t;->a()Lcom/g/gysdk/a/t;

    move-result-object v3

    invoke-virtual {p0}, Lcom/g/gysdk/a/ae$c;->h()J

    move-result-wide v5

    invoke-virtual {p0}, Lcom/g/gysdk/a/ae$c;->b()Lcom/g/gysdk/a/ae$a;

    move-result-object v7

    invoke-virtual {p0}, Lcom/g/gysdk/a/ae$c;->d()Lcom/g/gysdk/a/ae$a;

    move-result-object v8

    invoke-virtual {p0}, Lcom/g/gysdk/a/ae$c;->c()Lcom/g/gysdk/a/ae$a;

    move-result-object v9

    const-string v4, "register"

    invoke-virtual/range {v3 .. v9}, Lcom/g/gysdk/a/t;->a(Ljava/lang/String;JLcom/g/gysdk/a/ae$a;Lcom/g/gysdk/a/ae$a;Lcom/g/gysdk/a/ae$a;)V

    return-void
.end method

.method static synthetic a(Lcom/g/gysdk/a/as;IZJ)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/g/gysdk/a/e;->b(Lcom/g/gysdk/a/as;IZJ)V

    return-void
.end method

.method public static b()I
    .locals 1

    sget-object v0, Lcom/g/gysdk/a/e;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    return v0
.end method

.method private static b(Z)Lcom/g/gysdk/b;
    .locals 3

    invoke-static {p0}, Lcom/g/gysdk/a/ae;->a(Z)Lcom/g/gysdk/a/ae$c;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/g/gysdk/a/ae$c;->e()I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, -0x1

    :goto_0
    const/16 v2, 0x3e8

    if-eq v1, v2, :cond_3

    const v2, 0x9c44

    if-eq v1, v2, :cond_2

    const/16 v2, 0x7149

    if-eq v1, v2, :cond_3

    const/16 v2, 0x714a

    if-eq v1, v2, :cond_3

    new-instance p0, Lcom/g/gysdk/b;

    sget-object v1, Lcom/g/gysdk/GyCode;->UNKNOWN_ERROR:Lcom/g/gysdk/GyCode;

    sget-object v2, Lcom/g/gysdk/GyErrorCode;->SERVER_RETURN_ERROR:Lcom/g/gysdk/GyErrorCode;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/g/gysdk/a/ae$c;->g()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_1
    const-string v0, "\u6ce8\u518c\u7f51\u7edc\u8bf7\u6c42\u9519\u8bef"

    :goto_1
    invoke-direct {p0, v1, v2, v0}, Lcom/g/gysdk/b;-><init>(Lcom/g/gysdk/GyCode;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;)V

    return-object p0

    :cond_2
    new-instance p0, Lcom/g/gysdk/b;

    sget-object v1, Lcom/g/gysdk/GyCode;->UNKNOWN_ERROR:Lcom/g/gysdk/GyCode;

    sget-object v2, Lcom/g/gysdk/GyErrorCode;->APPID_INVALID:Lcom/g/gysdk/GyErrorCode;

    invoke-virtual {v0}, Lcom/g/gysdk/a/ae$c;->g()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v1, v2, v0}, Lcom/g/gysdk/b;-><init>(Lcom/g/gysdk/GyCode;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;)V

    return-object p0

    :cond_3
    invoke-static {v0, p0}, Lcom/g/gysdk/a/e;->a(Lcom/g/gysdk/a/ae$c;Z)V

    new-instance p0, Lcom/g/gysdk/b;

    sget-object v0, Lcom/g/gysdk/GyCode;->SUCCESS:Lcom/g/gysdk/GyCode;

    sget-object v1, Lcom/g/gysdk/GyErrorCode;->SUCCESS:Lcom/g/gysdk/GyErrorCode;

    const-string v2, "\u6ce8\u518c\u6210\u529f"

    invoke-direct {p0, v0, v1, v2}, Lcom/g/gysdk/b;-><init>(Lcom/g/gysdk/GyCode;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;)V

    return-object p0
.end method

.method private static b(Lcom/g/gysdk/a/as;IZJ)V
    .locals 7

    sget-object v0, Lcom/g/gysdk/a/aq$b;->d:Lcom/g/gysdk/a/aq$b;

    new-instance v1, Lcom/g/gysdk/a/e$2;

    move-object v4, p0

    move v2, p1

    move v3, p2

    move-wide v5, p3

    invoke-direct/range {v1 .. v6}, Lcom/g/gysdk/a/e$2;-><init>(IZLcom/g/gysdk/a/as;J)V

    rsub-int/lit8 p0, v2, 0x2

    int-to-long p0, p0

    const-wide/16 p2, 0x64

    mul-long p0, p0, p2

    invoke-static {v0, v1, p0, p1}, Lcom/g/gysdk/a/aq;->a(Lcom/g/gysdk/a/aq$b;Ljava/lang/Runnable;J)V

    return-void
.end method

.method public static c()V
    .locals 4

    sget-object v0, Lcom/g/gysdk/a/e;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicInteger;->compareAndSet(II)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "checkRegister already done"

    invoke-static {v0}, Lcom/g/gysdk/a/ap;->c(Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-string v2, "register"

    invoke-static {v2}, Lcom/g/gysdk/a/as;->b(Ljava/lang/String;)Lcom/g/gysdk/a/as$a;

    move-result-object v2

    new-instance v3, Lcom/g/gysdk/a/e$1;

    invoke-direct {v3, v0, v1}, Lcom/g/gysdk/a/e$1;-><init>(J)V

    invoke-virtual {v2, v3}, Lcom/g/gysdk/a/as$a;->a(Lcom/g/gysdk/a/as$b;)V

    return-void
.end method

.method static synthetic d()I
    .locals 1

    invoke-static {}, Lcom/g/gysdk/a/e;->h()I

    move-result v0

    return v0
.end method

.method static synthetic e()Z
    .locals 1

    sget-boolean v0, Lcom/g/gysdk/a/e;->b:Z

    return v0
.end method

.method static synthetic f()Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 1

    sget-object v0, Lcom/g/gysdk/a/e;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object v0
.end method

.method static synthetic g()Lcom/g/gysdk/b;
    .locals 1

    sget-object v0, Lcom/g/gysdk/a/e;->c:Lcom/g/gysdk/b;

    return-object v0
.end method

.method private static h()I
    .locals 7

    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Lcom/g/gysdk/a/h;->a()Lcom/g/gysdk/a/i;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/g/gysdk/a/i;->a(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_0

    return v0

    :cond_0
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "a"

    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "d"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "e"

    invoke-virtual {v3, v5, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v5

    sput-boolean v5, Lcom/g/gysdk/a/e;->b:Z

    sget-object v5, Lcom/g/gysdk/a/d;->e:Ljava/lang/String;

    invoke-static {v1, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    sget-object v1, Lcom/g/gysdk/a/d;->h:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    sput-object v4, Lcom/g/gysdk/a/d;->h:Ljava/lang/String;

    :cond_1
    const-string v1, "c"

    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v5, Lcom/g/gysdk/a/d;->g:Ljava/lang/String;

    invoke-static {v5, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    return v0

    :cond_2
    sget-object v1, Lcom/g/gysdk/a/d;->h:Ljava/lang/String;

    invoke-static {v1, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    return v0

    :cond_3
    const-string v1, "b"

    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v3

    invoke-static {}, Lcom/g/gysdk/a/k;->c()J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v3, 0x3e8

    mul-long v0, v0, v3

    cmp-long v3, v5, v0

    if-lez v3, :cond_4

    const/4 v0, 0x2

    return v0

    :cond_4
    return v2

    :cond_5
    return v0

    :catchall_0
    move-exception v1

    invoke-static {v1}, Lcom/g/gysdk/a/ap;->c(Ljava/lang/Throwable;)V

    return v0
.end method

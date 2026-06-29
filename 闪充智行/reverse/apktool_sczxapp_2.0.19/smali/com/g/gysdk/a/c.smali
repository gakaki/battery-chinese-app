.class public Lcom/g/gysdk/a/c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/g/gysdk/a/c$a;
    }
.end annotation


# static fields
.field private static final a:[Lcom/g/gysdk/a;

.field private static final b:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static final c:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static final d:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/g/gysdk/a;",
            ">;"
        }
    .end annotation
.end field

.field private static final e:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static final f:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static final g:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x0

    new-array v1, v0, [Lcom/g/gysdk/a;

    sput-object v1, Lcom/g/gysdk/a/c;->a:[Lcom/g/gysdk/a;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v1, Lcom/g/gysdk/a/c;->b:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v1, Lcom/g/gysdk/a/c;->c:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sput-object v1, Lcom/g/gysdk/a/c;->d:Ljava/util/List;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v1, Lcom/g/gysdk/a/c;->e:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v1, Lcom/g/gysdk/a/c;->f:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v1, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v1, Lcom/g/gysdk/a/c;->g:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method public static a()Lcom/g/gysdk/GyPreloginResult;
    .locals 3

    new-instance v0, Lcom/g/gysdk/GyPreloginResult;

    invoke-direct {v0}, Lcom/g/gysdk/GyPreloginResult;-><init>()V

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/g/gysdk/a/c;->a(Z)Z

    move-result v2

    invoke-virtual {v0, v2}, Lcom/g/gysdk/GyPreloginResult;->setValid(Z)V

    const/4 v2, -0x2

    invoke-static {v2}, Lcom/g/gysdk/a/aw;->a(I)Lcom/g/gysdk/a/ax;

    move-result-object v2

    iget-object v2, v2, Lcom/g/gysdk/a/ax;->f:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/g/gysdk/GyPreloginResult;->setOperator(Ljava/lang/String;)V

    invoke-static {}, Lcom/g/gysdk/a/t;->a()Lcom/g/gysdk/a/t;

    move-result-object v2

    invoke-virtual {v2}, Lcom/g/gysdk/a/t;->i()[Ljava/lang/String;

    move-result-object v2

    aget-object v1, v2, v1

    invoke-virtual {v0, v1}, Lcom/g/gysdk/GyPreloginResult;->setPrivacyName(Ljava/lang/String;)V

    const/4 v1, 0x1

    aget-object v1, v2, v1

    invoke-virtual {v0, v1}, Lcom/g/gysdk/GyPreloginResult;->setPrivacyUrl(Ljava/lang/String;)V

    return-object v0
.end method

.method static synthetic a(Lcom/g/gysdk/GyCode;Ljava/lang/Object;Ljava/lang/Throwable;)Lcom/g/gysdk/b;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/g/gysdk/a/c;->b(Lcom/g/gysdk/GyCode;Ljava/lang/Object;Ljava/lang/Throwable;)Lcom/g/gysdk/b;

    move-result-object p0

    return-object p0
.end method

.method public static a(ILcom/g/gysdk/a;)V
    .locals 5

    sget-object v0, Lcom/g/gysdk/a/c;->d:Ljava/util/List;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/g/gysdk/a/c;->c:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    monitor-exit v0

    return-void

    :cond_0
    invoke-virtual {v1, v3}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-string v2, "preLogin"

    int-to-long v3, p0

    invoke-static {v2, v3, v4}, Lcom/g/gysdk/a/as;->a(Ljava/lang/String;J)Lcom/g/gysdk/a/as$a;

    move-result-object v2

    const-string v3, "gy_init"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/g/gysdk/a/as$a;->a([Ljava/lang/String;)Lcom/g/gysdk/a/as$a;

    move-result-object v2

    new-instance v3, Lcom/g/gysdk/a/c$3;

    invoke-direct {v3, v0, v1, p0, p1}, Lcom/g/gysdk/a/c$3;-><init>(JILcom/g/gysdk/a;)V

    invoke-virtual {v2, v3}, Lcom/g/gysdk/a/as$a;->a(Lcom/g/gysdk/a/as$b;)V

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static a(Landroid/content/Context;Lcom/g/gysdk/a;)V
    .locals 3

    if-eqz p0, :cond_4

    :try_start_0
    invoke-static {p0}, Lcom/getui/gtc/base/util/CommonUtil;->isMainProcess(Landroid/content/Context;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_3

    sget-object v0, Lcom/g/gysdk/a/c;->b:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicInteger;->compareAndSet(II)Z

    move-result v1

    if-nez v1, :cond_2

    const-string p0, "gysdk already inited, please not init again!"

    invoke-static {p0}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p0

    const/4 v0, 0x2

    const-string v1, "already inited"

    if-ne p0, v0, :cond_0

    new-instance p0, Lcom/g/gysdk/b;

    sget-object v0, Lcom/g/gysdk/GyCode;->SUCCESS:Lcom/g/gysdk/GyCode;

    sget-object v2, Lcom/g/gysdk/GyErrorCode;->SUCCESS:Lcom/g/gysdk/GyErrorCode;

    invoke-direct {p0, v0, v2, v1}, Lcom/g/gysdk/b;-><init>(Lcom/g/gysdk/GyCode;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;)V

    invoke-static {p1, p0}, Lcom/g/gysdk/a;->a(Lcom/g/gysdk/a;Lcom/g/gysdk/b;)V

    return-void

    :cond_0
    const/4 v0, 0x3

    if-ne p0, v0, :cond_1

    new-instance p0, Lcom/g/gysdk/b;

    sget-object v0, Lcom/g/gysdk/GyCode;->UNKNOWN_ERROR:Lcom/g/gysdk/GyCode;

    sget-object v2, Lcom/g/gysdk/GyErrorCode;->SDK_INIT_ERROR:Lcom/g/gysdk/GyErrorCode;

    invoke-direct {p0, v0, v2, v1}, Lcom/g/gysdk/b;-><init>(Lcom/g/gysdk/GyCode;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;)V

    invoke-static {p1, p0}, Lcom/g/gysdk/a;->a(Lcom/g/gysdk/a;Lcom/g/gysdk/b;)V

    return-void

    :cond_1
    new-instance p0, Lcom/g/gysdk/b;

    sget-object v0, Lcom/g/gysdk/GyCode;->UNKNOWN_ERROR:Lcom/g/gysdk/GyCode;

    sget-object v1, Lcom/g/gysdk/GyErrorCode;->OPERATE_DOING:Lcom/g/gysdk/GyErrorCode;

    const-string v2, "Initializing"

    invoke-direct {p0, v0, v1, v2}, Lcom/g/gysdk/b;-><init>(Lcom/g/gysdk/GyCode;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;)V

    invoke-static {p1, p0}, Lcom/g/gysdk/a;->a(Lcom/g/gysdk/a;Lcom/g/gysdk/b;)V

    return-void

    :cond_2
    const-string v0, "gy_init"

    invoke-static {v0}, Lcom/g/gysdk/a/as;->b(Ljava/lang/String;)Lcom/g/gysdk/a/as$a;

    move-result-object v0

    new-instance v1, Lcom/g/gysdk/a/c$1;

    invoke-direct {v1, p0, p1}, Lcom/g/gysdk/a/c$1;-><init>(Landroid/content/Context;Lcom/g/gysdk/a;)V

    invoke-virtual {v0, v1}, Lcom/g/gysdk/a/as$a;->a(Lcom/g/gysdk/a/as$b;)V

    return-void

    :cond_3
    :try_start_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "not main process"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0

    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "context is null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    const-string v0, "gysdk init exception:"

    invoke-static {v0, p0}, Lcom/g/gysdk/a/ao;->a(Ljava/lang/String;Ljava/lang/Throwable;)V

    new-instance v0, Lcom/g/gysdk/b;

    sget-object v1, Lcom/g/gysdk/GyCode;->UNKNOWN_ERROR:Lcom/g/gysdk/GyCode;

    sget-object v2, Lcom/g/gysdk/GyErrorCode;->SDK_INIT_ERROR:Lcom/g/gysdk/GyErrorCode;

    invoke-static {p0}, Lcom/g/gysdk/a/ar;->a(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, v2, p0}, Lcom/g/gysdk/b;-><init>(Lcom/g/gysdk/GyCode;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;)V

    invoke-static {p1, v0}, Lcom/g/gysdk/a;->a(Lcom/g/gysdk/a;Lcom/g/gysdk/b;)V

    return-void
.end method

.method public static a(Ljava/lang/String;ILcom/g/gysdk/a;)V
    .locals 7

    sget-object v0, Lcom/g/gysdk/a/c;->f:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    const-string p0, "preVerify doing, pls retry later"

    invoke-static {p0}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/String;)V

    new-instance p0, Lcom/g/gysdk/b;

    sget-object p1, Lcom/g/gysdk/GyCode;->PREVERIFY_ERROR:Lcom/g/gysdk/GyCode;

    sget-object v0, Lcom/g/gysdk/GyErrorCode;->OPERATE_DOING:Lcom/g/gysdk/GyErrorCode;

    const-string v1, ""

    invoke-direct {p0, p1, v0, v1}, Lcom/g/gysdk/b;-><init>(Lcom/g/gysdk/GyCode;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;)V

    const-string p1, "getAccessCode"

    invoke-virtual {p0, p1, v1}, Lcom/g/gysdk/b;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/g/gysdk/b;

    move-result-object p0

    invoke-static {p2, p0}, Lcom/g/gysdk/a;->a(Lcom/g/gysdk/a;Lcom/g/gysdk/b;)V

    return-void

    :cond_0
    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-string v0, "preVerify"

    int-to-long v4, p1

    invoke-static {v0, v4, v5}, Lcom/g/gysdk/a/as;->a(Ljava/lang/String;J)Lcom/g/gysdk/a/as$a;

    move-result-object v0

    const-string v1, "gy_init"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/g/gysdk/a/as$a;->a([Ljava/lang/String;)Lcom/g/gysdk/a/as$a;

    move-result-object v6

    new-instance v0, Lcom/g/gysdk/a/c$5;

    move-object v1, p0

    move v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/g/gysdk/a/c$5;-><init>(Ljava/lang/String;JILcom/g/gysdk/a;)V

    invoke-virtual {v6, v0}, Lcom/g/gysdk/a/as$a;->a(Lcom/g/gysdk/a/as$b;)V

    return-void
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILcom/g/gysdk/a;)V
    .locals 10

    sget-object v0, Lcom/g/gysdk/a/c;->g:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    const-string p0, "verify doing, pls retry later"

    invoke-static {p0}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/String;)V

    new-instance p0, Lcom/g/gysdk/b;

    sget-object p1, Lcom/g/gysdk/GyCode;->VERIFY_ERROR:Lcom/g/gysdk/GyCode;

    sget-object p2, Lcom/g/gysdk/GyErrorCode;->OPERATE_DOING:Lcom/g/gysdk/GyErrorCode;

    const-string p3, ""

    invoke-direct {p0, p1, p2, p3}, Lcom/g/gysdk/b;-><init>(Lcom/g/gysdk/GyCode;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;)V

    invoke-static {p5, p0}, Lcom/g/gysdk/a;->a(Lcom/g/gysdk/a;Lcom/g/gysdk/b;)V

    return-void

    :cond_0
    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const-string v0, "verify"

    int-to-long v3, p4

    invoke-static {v0, v3, v4}, Lcom/g/gysdk/a/as;->a(Ljava/lang/String;J)Lcom/g/gysdk/a/as$a;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v2, v1}, Lcom/g/gysdk/a/as$a;->a(II)Lcom/g/gysdk/a/as$a;

    move-result-object v9

    new-instance v0, Lcom/g/gysdk/a/c$6;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v7, p4

    move-object v8, p5

    invoke-direct/range {v0 .. v8}, Lcom/g/gysdk/a/c$6;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJILcom/g/gysdk/a;)V

    invoke-virtual {v9, v0}, Lcom/g/gysdk/a/as$a;->a(Lcom/g/gysdk/a/as$b;)V

    return-void
.end method

.method public static a(ZLcom/g/gysdk/EloginActivityParam;ILcom/g/gysdk/a;)V
    .locals 8

    sget-object v0, Lcom/g/gysdk/a/c;->e:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    const-string p0, "login doing, pls retry later"

    invoke-static {p0}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/String;)V

    new-instance p0, Lcom/g/gysdk/b;

    sget-object p1, Lcom/g/gysdk/GyCode;->LOGIN_ERROR:Lcom/g/gysdk/GyCode;

    sget-object p2, Lcom/g/gysdk/GyErrorCode;->OPERATE_DOING:Lcom/g/gysdk/GyErrorCode;

    const-string v0, "\u91cd\u590d"

    invoke-direct {p0, p1, p2, v0}, Lcom/g/gysdk/b;-><init>(Lcom/g/gysdk/GyCode;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;)V

    invoke-static {}, Lcom/g/gysdk/a/t;->a()Lcom/g/gysdk/a/t;

    move-result-object p1

    invoke-virtual {p1}, Lcom/g/gysdk/a/t;->f()Ljava/lang/String;

    move-result-object p1

    const-string p2, "eLogin"

    invoke-virtual {p0, p2, p1}, Lcom/g/gysdk/b;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/g/gysdk/b;

    move-result-object p0

    invoke-static {p3, p0}, Lcom/g/gysdk/a;->a(Lcom/g/gysdk/a;Lcom/g/gysdk/b;)V

    return-void

    :cond_0
    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    const/4 v0, 0x1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-string v1, "login"

    int-to-long v4, p2

    invoke-static {v1, v4, v5}, Lcom/g/gysdk/a/as;->a(Ljava/lang/String;J)Lcom/g/gysdk/a/as$a;

    move-result-object v1

    const/4 v4, 0x2

    invoke-virtual {v1, v0, v4}, Lcom/g/gysdk/a/as$a;->a(II)Lcom/g/gysdk/a/as$a;

    move-result-object v7

    new-instance v0, Lcom/g/gysdk/a/c$4;

    move v1, p0

    move-object v5, p1

    move v4, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lcom/g/gysdk/a/c$4;-><init>(ZJILcom/g/gysdk/EloginActivityParam;Lcom/g/gysdk/a;)V

    invoke-virtual {v7, v0}, Lcom/g/gysdk/a/as$a;->a(Lcom/g/gysdk/a/as$b;)V

    return-void
.end method

.method public static a(Z)Z
    .locals 1

    invoke-static {}, Lcom/g/gysdk/a/t;->a()Lcom/g/gysdk/a/t;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/g/gysdk/a/t;->b(Z)Z

    move-result p0

    return p0
.end method

.method private static b(Lcom/g/gysdk/GyCode;Ljava/lang/Object;Ljava/lang/Throwable;)Lcom/g/gysdk/b;
    .locals 1

    sget-object v0, Lcom/g/gysdk/a/c;->b:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-nez v0, :cond_0

    new-instance p1, Lcom/g/gysdk/b;

    sget-object p2, Lcom/g/gysdk/GyErrorCode;->SDK_NOT_INITED:Lcom/g/gysdk/GyErrorCode;

    const-string v0, ""

    invoke-direct {p1, p0, p2, v0}, Lcom/g/gysdk/b;-><init>(Lcom/g/gysdk/GyCode;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;)V

    return-object p1

    :cond_0
    invoke-static {p1}, Lcom/g/gysdk/b;->a(Ljava/lang/Object;)Lcom/g/gysdk/b;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/g/gysdk/b;->a()Z

    move-result v0

    if-eqz v0, :cond_1

    return-object p1

    :cond_1
    if-nez p1, :cond_2

    invoke-static {}, Lcom/g/gysdk/a/e;->a()Lcom/g/gysdk/b;

    move-result-object p1

    :cond_2
    if-nez p1, :cond_3

    invoke-static {p0, p2}, Lcom/g/gysdk/b;->a(Lcom/g/gysdk/GyCode;Ljava/lang/Throwable;)Lcom/g/gysdk/b;

    move-result-object p0

    return-object p0

    :cond_3
    return-object p1
.end method

.method static synthetic b()Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 1

    sget-object v0, Lcom/g/gysdk/a/c;->b:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object v0
.end method

.method static synthetic c()V
    .locals 0

    invoke-static {}, Lcom/g/gysdk/a/c;->j()V

    return-void
.end method

.method static synthetic d()Ljava/util/List;
    .locals 1

    sget-object v0, Lcom/g/gysdk/a/c;->d:Ljava/util/List;

    return-object v0
.end method

.method static synthetic e()Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 1

    sget-object v0, Lcom/g/gysdk/a/c;->c:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object v0
.end method

.method static synthetic f()[Lcom/g/gysdk/a;
    .locals 1

    sget-object v0, Lcom/g/gysdk/a/c;->a:[Lcom/g/gysdk/a;

    return-object v0
.end method

.method static synthetic g()Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 1

    sget-object v0, Lcom/g/gysdk/a/c;->e:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object v0
.end method

.method static synthetic h()Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 1

    sget-object v0, Lcom/g/gysdk/a/c;->f:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object v0
.end method

.method static synthetic i()Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 1

    sget-object v0, Lcom/g/gysdk/a/c;->g:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object v0
.end method

.method private static j()V
    .locals 6

    sget-boolean v0, Lcom/g/gysdk/a/d;->i:Z

    if-nez v0, :cond_0

    const-string v0, "checkAutoPreLogin not allow"

    invoke-static {v0}, Lcom/g/gysdk/a/ap;->a(Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {}, Lcom/g/gysdk/a/d;->c()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/g/gysdk/a/aw;->a(Landroid/content/Context;)Lcom/g/gysdk/GyErrorCode;

    move-result-object v0

    sget-object v1, Lcom/g/gysdk/GyErrorCode;->SUCCESS:Lcom/g/gysdk/GyErrorCode;

    if-eq v0, v1, :cond_1

    const-string v0, "checkAutoPreLogin skipped, because no mobile data"

    invoke-static {v0}, Lcom/g/gysdk/a/ap;->a(Ljava/lang/String;)V

    return-void

    :cond_1
    invoke-static {}, Lcom/g/gysdk/a/k;->d()Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    invoke-static {}, Lcom/g/gysdk/a/h;->a()Lcom/g/gysdk/a/i;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/g/gysdk/a/i;->a(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    :try_start_0
    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    invoke-static {}, Lcom/g/gysdk/a/k;->e()J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v4, 0x3e8

    mul-long v0, v0, v4

    cmp-long v4, v2, v0

    if-gtz v4, :cond_3

    :goto_0
    return-void

    :catchall_0
    move-exception v0

    const-string v1, "lastAutoPreLoginTime convert to long failed"

    invoke-static {v1, v0}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_3
    new-instance v0, Lcom/g/gysdk/a/c$a;

    new-instance v1, Lcom/g/gysdk/a/c$2;

    invoke-direct {v1}, Lcom/g/gysdk/a/c$2;-><init>()V

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/g/gysdk/a/c$a;-><init>(Lcom/g/gysdk/GyCallBack;Z)V

    const/16 v1, 0x2710

    invoke-static {v1, v0}, Lcom/g/gysdk/a/c;->a(ILcom/g/gysdk/a;)V

    return-void
.end method

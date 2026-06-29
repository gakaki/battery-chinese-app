.class public final Lcom/amap/api/col/3sl/mc;
.super Ljava/lang/Object;
.source "BasicThreadFactory.java"

# interfaces
.implements Ljava/util/concurrent/ThreadFactory;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3sl/mc$a;
    }
.end annotation


# static fields
.field private static final k:I

.field private static final l:I

.field private static final m:I


# instance fields
.field private final a:Ljava/util/concurrent/atomic/AtomicLong;

.field private final b:Ljava/util/concurrent/ThreadFactory;

.field private final c:Ljava/lang/Thread$UncaughtExceptionHandler;

.field private final d:Ljava/lang/String;

.field private final e:Ljava/lang/Integer;

.field private final f:Ljava/lang/Boolean;

.field private final g:I

.field private final h:I

.field private final i:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private final j:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 240
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v0

    sput v0, Lcom/amap/api/col/3sl/mc;->k:I

    add-int/lit8 v1, v0, -0x1

    const/4 v2, 0x4

    .line 245
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x2

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    sput v1, Lcom/amap/api/col/3sl/mc;->l:I

    mul-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/amap/api/col/3sl/mc;->m:I

    return-void
.end method

.method private constructor <init>(Lcom/amap/api/col/3sl/mc$a;)V
    .locals 2

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    invoke-static {p1}, Lcom/amap/api/col/3sl/mc$a;->a(Lcom/amap/api/col/3sl/mc$a;)Ljava/util/concurrent/ThreadFactory;

    move-result-object v0

    if-nez v0, :cond_0

    .line 82
    invoke-static {}, Ljava/util/concurrent/Executors;->defaultThreadFactory()Ljava/util/concurrent/ThreadFactory;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/mc;->b:Ljava/util/concurrent/ThreadFactory;

    goto :goto_0

    .line 84
    :cond_0
    invoke-static {p1}, Lcom/amap/api/col/3sl/mc$a;->a(Lcom/amap/api/col/3sl/mc$a;)Ljava/util/concurrent/ThreadFactory;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/mc;->b:Ljava/util/concurrent/ThreadFactory;

    .line 87
    :goto_0
    invoke-static {p1}, Lcom/amap/api/col/3sl/mc$a;->b(Lcom/amap/api/col/3sl/mc$a;)I

    move-result v0

    iput v0, p0, Lcom/amap/api/col/3sl/mc;->g:I

    sget v1, Lcom/amap/api/col/3sl/mc;->m:I

    iput v1, p0, Lcom/amap/api/col/3sl/mc;->h:I

    if-lt v1, v0, :cond_3

    .line 95
    invoke-static {p1}, Lcom/amap/api/col/3sl/mc$a;->c(Lcom/amap/api/col/3sl/mc$a;)I

    move-result v0

    iput v0, p0, Lcom/amap/api/col/3sl/mc;->j:I

    .line 97
    invoke-static {p1}, Lcom/amap/api/col/3sl/mc$a;->d(Lcom/amap/api/col/3sl/mc$a;)Ljava/util/concurrent/BlockingQueue;

    move-result-object v0

    if-nez v0, :cond_1

    .line 98
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    const/16 v1, 0x100

    invoke-direct {v0, v1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/mc;->i:Ljava/util/concurrent/BlockingQueue;

    goto :goto_1

    .line 100
    :cond_1
    invoke-static {p1}, Lcom/amap/api/col/3sl/mc$a;->d(Lcom/amap/api/col/3sl/mc$a;)Ljava/util/concurrent/BlockingQueue;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/mc;->i:Ljava/util/concurrent/BlockingQueue;

    .line 103
    :goto_1
    invoke-static {p1}, Lcom/amap/api/col/3sl/mc$a;->e(Lcom/amap/api/col/3sl/mc$a;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "amap-threadpool"

    iput-object v0, p0, Lcom/amap/api/col/3sl/mc;->d:Ljava/lang/String;

    goto :goto_2

    .line 106
    :cond_2
    invoke-static {p1}, Lcom/amap/api/col/3sl/mc$a;->e(Lcom/amap/api/col/3sl/mc$a;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/mc;->d:Ljava/lang/String;

    .line 109
    :goto_2
    invoke-static {p1}, Lcom/amap/api/col/3sl/mc$a;->f(Lcom/amap/api/col/3sl/mc$a;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/mc;->e:Ljava/lang/Integer;

    .line 110
    invoke-static {p1}, Lcom/amap/api/col/3sl/mc$a;->g(Lcom/amap/api/col/3sl/mc$a;)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/mc;->f:Ljava/lang/Boolean;

    .line 111
    invoke-static {p1}, Lcom/amap/api/col/3sl/mc$a;->h(Lcom/amap/api/col/3sl/mc$a;)Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/mc;->c:Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 113
    new-instance p1, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {p1}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3sl/mc;->a:Ljava/util/concurrent/atomic/AtomicLong;

    return-void

    .line 92
    :cond_3
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "maxPoolSize must > corePoolSize!"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method synthetic constructor <init>(Lcom/amap/api/col/3sl/mc$a;B)V
    .locals 0

    .line 22
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/mc;-><init>(Lcom/amap/api/col/3sl/mc$a;)V

    return-void
.end method

.method static synthetic e()I
    .locals 1

    sget v0, Lcom/amap/api/col/3sl/mc;->l:I

    return v0
.end method

.method static synthetic f()I
    .locals 1

    sget v0, Lcom/amap/api/col/3sl/mc;->m:I

    return v0
.end method

.method private g()Ljava/util/concurrent/ThreadFactory;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/mc;->b:Ljava/util/concurrent/ThreadFactory;

    return-object v0
.end method

.method private h()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/mc;->d:Ljava/lang/String;

    return-object v0
.end method

.method private i()Ljava/lang/Boolean;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/mc;->f:Ljava/lang/Boolean;

    return-object v0
.end method

.method private j()Ljava/lang/Integer;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/mc;->e:Ljava/lang/Integer;

    return-object v0
.end method

.method private k()Ljava/lang/Thread$UncaughtExceptionHandler;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/mc;->c:Ljava/lang/Thread$UncaughtExceptionHandler;

    return-object v0
.end method


# virtual methods
.method public final a()I
    .locals 1

    iget v0, p0, Lcom/amap/api/col/3sl/mc;->g:I

    return v0
.end method

.method public final b()I
    .locals 1

    iget v0, p0, Lcom/amap/api/col/3sl/mc;->h:I

    return v0
.end method

.method public final c()Ljava/util/concurrent/BlockingQueue;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/concurrent/BlockingQueue<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/mc;->i:Ljava/util/concurrent/BlockingQueue;

    return-object v0
.end method

.method public final d()I
    .locals 1

    iget v0, p0, Lcom/amap/api/col/3sl/mc;->j:I

    return v0
.end method

.method public final newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 4

    .line 187
    new-instance v0, Lcom/amap/api/col/3sl/mc$1;

    invoke-direct {v0, p0, p1}, Lcom/amap/api/col/3sl/mc$1;-><init>(Lcom/amap/api/col/3sl/mc;Ljava/lang/Runnable;)V

    .line 197
    invoke-direct {p0}, Lcom/amap/api/col/3sl/mc;->g()Ljava/util/concurrent/ThreadFactory;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/concurrent/ThreadFactory;->newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;

    move-result-object p1

    .line 1209
    invoke-direct {p0}, Lcom/amap/api/col/3sl/mc;->h()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/mc;->a:Ljava/util/concurrent/atomic/AtomicLong;

    .line 1210
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 1211
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Lcom/amap/api/col/3sl/mc;->h()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "-%d"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 1214
    :cond_0
    invoke-direct {p0}, Lcom/amap/api/col/3sl/mc;->k()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1215
    invoke-direct {p0}, Lcom/amap/api/col/3sl/mc;->k()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 1218
    :cond_1
    invoke-direct {p0}, Lcom/amap/api/col/3sl/mc;->j()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 1219
    invoke-direct {p0}, Lcom/amap/api/col/3sl/mc;->j()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setPriority(I)V

    .line 1222
    :cond_2
    invoke-direct {p0}, Lcom/amap/api/col/3sl/mc;->i()Ljava/lang/Boolean;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 1223
    invoke-direct {p0}, Lcom/amap/api/col/3sl/mc;->i()Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    :cond_3
    return-object p1
.end method

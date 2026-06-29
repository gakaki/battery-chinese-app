.class public final Lcom/amap/api/col/3l/jc$a;
.super Ljava/lang/Object;
.source "BasicThreadFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/jc;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private a:Ljava/util/concurrent/ThreadFactory;

.field private b:Ljava/lang/Thread$UncaughtExceptionHandler;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/Integer;

.field private e:Ljava/lang/Boolean;

.field private f:I

.field private g:I

.field private h:I

.field private i:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 263
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 293
    invoke-static {}, Lcom/amap/api/col/3l/jc;->e()I

    move-result v0

    iput v0, p0, Lcom/amap/api/col/3l/jc$a;->f:I

    .line 299
    invoke-static {}, Lcom/amap/api/col/3l/jc;->f()I

    move-result v0

    iput v0, p0, Lcom/amap/api/col/3l/jc$a;->g:I

    const/16 v0, 0x1e

    .line 304
    iput v0, p0, Lcom/amap/api/col/3l/jc$a;->h:I

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3l/jc$a;)Ljava/util/concurrent/ThreadFactory;
    .locals 0

    .line 263
    iget-object p0, p0, Lcom/amap/api/col/3l/jc$a;->a:Ljava/util/concurrent/ThreadFactory;

    return-object p0
.end method

.method static synthetic b(Lcom/amap/api/col/3l/jc$a;)I
    .locals 0

    .line 263
    iget p0, p0, Lcom/amap/api/col/3l/jc$a;->f:I

    return p0
.end method

.method static synthetic c(Lcom/amap/api/col/3l/jc$a;)I
    .locals 0

    .line 263
    iget p0, p0, Lcom/amap/api/col/3l/jc$a;->h:I

    return p0
.end method

.method private c()V
    .locals 1

    const/4 v0, 0x0

    .line 427
    iput-object v0, p0, Lcom/amap/api/col/3l/jc$a;->a:Ljava/util/concurrent/ThreadFactory;

    .line 428
    iput-object v0, p0, Lcom/amap/api/col/3l/jc$a;->b:Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 429
    iput-object v0, p0, Lcom/amap/api/col/3l/jc$a;->c:Ljava/lang/String;

    .line 430
    iput-object v0, p0, Lcom/amap/api/col/3l/jc$a;->d:Ljava/lang/Integer;

    .line 431
    iput-object v0, p0, Lcom/amap/api/col/3l/jc$a;->e:Ljava/lang/Boolean;

    return-void
.end method

.method static synthetic d(Lcom/amap/api/col/3l/jc$a;)Ljava/util/concurrent/BlockingQueue;
    .locals 0

    .line 263
    iget-object p0, p0, Lcom/amap/api/col/3l/jc$a;->i:Ljava/util/concurrent/BlockingQueue;

    return-object p0
.end method

.method static synthetic e(Lcom/amap/api/col/3l/jc$a;)Ljava/lang/String;
    .locals 0

    .line 263
    iget-object p0, p0, Lcom/amap/api/col/3l/jc$a;->c:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic f(Lcom/amap/api/col/3l/jc$a;)Ljava/lang/Integer;
    .locals 0

    .line 263
    iget-object p0, p0, Lcom/amap/api/col/3l/jc$a;->d:Ljava/lang/Integer;

    return-object p0
.end method

.method static synthetic g(Lcom/amap/api/col/3l/jc$a;)Ljava/lang/Boolean;
    .locals 0

    .line 263
    iget-object p0, p0, Lcom/amap/api/col/3l/jc$a;->e:Ljava/lang/Boolean;

    return-object p0
.end method

.method static synthetic h(Lcom/amap/api/col/3l/jc$a;)Ljava/lang/Thread$UncaughtExceptionHandler;
    .locals 0

    .line 263
    iget-object p0, p0, Lcom/amap/api/col/3l/jc$a;->b:Ljava/lang/Thread$UncaughtExceptionHandler;

    return-object p0
.end method


# virtual methods
.method public final a()Lcom/amap/api/col/3l/jc$a;
    .locals 1

    const/4 v0, 0x1

    .line 383
    iput v0, p0, Lcom/amap/api/col/3l/jc$a;->f:I

    return-object p0
.end method

.method public final a(I)Lcom/amap/api/col/3l/jc$a;
    .locals 1

    .line 393
    iget v0, p0, Lcom/amap/api/col/3l/jc$a;->f:I

    if-lez v0, :cond_0

    .line 396
    iput p1, p0, Lcom/amap/api/col/3l/jc$a;->g:I

    return-object p0

    .line 394
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "corePoolSize  must > 0!"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final a(Ljava/lang/String;)Lcom/amap/api/col/3l/jc$a;
    .locals 1

    if-eqz p1, :cond_0

    .line 336
    iput-object p1, p0, Lcom/amap/api/col/3l/jc$a;->c:Ljava/lang/String;

    return-object p0

    .line 332
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "Naming pattern must not be null!"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final a(Ljava/util/concurrent/BlockingQueue;)Lcom/amap/api/col/3l/jc$a;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/BlockingQueue<",
            "Ljava/lang/Runnable;",
            ">;)",
            "Lcom/amap/api/col/3l/jc$a;"
        }
    .end annotation

    .line 419
    iput-object p1, p0, Lcom/amap/api/col/3l/jc$a;->i:Ljava/util/concurrent/BlockingQueue;

    return-object p0
.end method

.method public final b()Lcom/amap/api/col/3l/jc;
    .locals 2

    .line 440
    new-instance v0, Lcom/amap/api/col/3l/jc;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/amap/api/col/3l/jc;-><init>(Lcom/amap/api/col/3l/jc$a;B)V

    .line 441
    invoke-direct {p0}, Lcom/amap/api/col/3l/jc$a;->c()V

    return-object v0
.end method

.class public final Lcom/amap/api/col/s/ew$a;
.super Ljava/lang/Object;
.source "BasicThreadFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/s/ew;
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
    invoke-static {}, Lcom/amap/api/col/s/ew;->e()I

    move-result v0

    iput v0, p0, Lcom/amap/api/col/s/ew$a;->f:I

    .line 299
    invoke-static {}, Lcom/amap/api/col/s/ew;->f()I

    move-result v0

    iput v0, p0, Lcom/amap/api/col/s/ew$a;->g:I

    const/16 v0, 0x1e

    .line 304
    iput v0, p0, Lcom/amap/api/col/s/ew$a;->h:I

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/s/ew$a;)Ljava/util/concurrent/ThreadFactory;
    .locals 0

    .line 263
    iget-object p0, p0, Lcom/amap/api/col/s/ew$a;->a:Ljava/util/concurrent/ThreadFactory;

    return-object p0
.end method

.method static synthetic b(Lcom/amap/api/col/s/ew$a;)I
    .locals 0

    .line 263
    iget p0, p0, Lcom/amap/api/col/s/ew$a;->f:I

    return p0
.end method

.method private b()V
    .locals 1

    const/4 v0, 0x0

    .line 427
    iput-object v0, p0, Lcom/amap/api/col/s/ew$a;->a:Ljava/util/concurrent/ThreadFactory;

    .line 428
    iput-object v0, p0, Lcom/amap/api/col/s/ew$a;->b:Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 429
    iput-object v0, p0, Lcom/amap/api/col/s/ew$a;->c:Ljava/lang/String;

    .line 430
    iput-object v0, p0, Lcom/amap/api/col/s/ew$a;->d:Ljava/lang/Integer;

    .line 431
    iput-object v0, p0, Lcom/amap/api/col/s/ew$a;->e:Ljava/lang/Boolean;

    return-void
.end method

.method static synthetic c(Lcom/amap/api/col/s/ew$a;)I
    .locals 0

    .line 263
    iget p0, p0, Lcom/amap/api/col/s/ew$a;->h:I

    return p0
.end method

.method static synthetic d(Lcom/amap/api/col/s/ew$a;)Ljava/util/concurrent/BlockingQueue;
    .locals 0

    .line 263
    iget-object p0, p0, Lcom/amap/api/col/s/ew$a;->i:Ljava/util/concurrent/BlockingQueue;

    return-object p0
.end method

.method static synthetic e(Lcom/amap/api/col/s/ew$a;)Ljava/lang/String;
    .locals 0

    .line 263
    iget-object p0, p0, Lcom/amap/api/col/s/ew$a;->c:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic f(Lcom/amap/api/col/s/ew$a;)Ljava/lang/Integer;
    .locals 0

    .line 263
    iget-object p0, p0, Lcom/amap/api/col/s/ew$a;->d:Ljava/lang/Integer;

    return-object p0
.end method

.method static synthetic g(Lcom/amap/api/col/s/ew$a;)Ljava/lang/Boolean;
    .locals 0

    .line 263
    iget-object p0, p0, Lcom/amap/api/col/s/ew$a;->e:Ljava/lang/Boolean;

    return-object p0
.end method

.method static synthetic h(Lcom/amap/api/col/s/ew$a;)Ljava/lang/Thread$UncaughtExceptionHandler;
    .locals 0

    .line 263
    iget-object p0, p0, Lcom/amap/api/col/s/ew$a;->b:Ljava/lang/Thread$UncaughtExceptionHandler;

    return-object p0
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Lcom/amap/api/col/s/ew$a;
    .locals 0

    .line 336
    iput-object p1, p0, Lcom/amap/api/col/s/ew$a;->c:Ljava/lang/String;

    return-object p0
.end method

.method public final a()Lcom/amap/api/col/s/ew;
    .locals 2

    .line 440
    new-instance v0, Lcom/amap/api/col/s/ew;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/amap/api/col/s/ew;-><init>(Lcom/amap/api/col/s/ew$a;B)V

    .line 441
    invoke-direct {p0}, Lcom/amap/api/col/s/ew$a;->b()V

    return-object v0
.end method

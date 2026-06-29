.class public Lcom/g/gysdk/a/as;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/g/gysdk/a/as$c;,
        Lcom/g/gysdk/a/as$b;,
        Lcom/g/gysdk/a/as$a;
    }
.end annotation


# static fields
.field private static final f:[Ljava/lang/String;

.field private static final g:[Lcom/g/gysdk/a/as;

.field private static final h:Landroid/os/Handler;

.field private static final i:Ljava/lang/Object;

.field private static final j:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static final k:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/g/gysdk/a/as;",
            ">;"
        }
    .end annotation
.end field

.field private static final l:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final a:J

.field public final b:Ljava/lang/String;

.field public final c:Lcom/g/gysdk/a/aq$b;

.field public final d:Lcom/g/gysdk/a/aq$b;

.field public final e:[Ljava/lang/String;

.field private final m:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final n:Lcom/g/gysdk/a/as$b;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/String;

    sput-object v1, Lcom/g/gysdk/a/as;->f:[Ljava/lang/String;

    new-array v0, v0, [Lcom/g/gysdk/a/as;

    sput-object v0, Lcom/g/gysdk/a/as;->g:[Lcom/g/gysdk/a/as;

    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "GyWorker-SafeHandlerThread"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    new-instance v1, Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v1, Lcom/g/gysdk/a/as;->h:Landroid/os/Handler;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/g/gysdk/a/as;->i:Ljava/lang/Object;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lcom/g/gysdk/a/as;->j:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/g/gysdk/a/as;->k:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/g/gysdk/a/as;->l:Ljava/util/List;

    return-void
.end method

.method constructor <init>(Lcom/g/gysdk/a/as$a;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/g/gysdk/a/as;->m:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-static {p1}, Lcom/g/gysdk/a/as$a;->a(Lcom/g/gysdk/a/as$a;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/g/gysdk/a/as;->a:J

    invoke-static {p1}, Lcom/g/gysdk/a/as$a;->b(Lcom/g/gysdk/a/as$a;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/g/gysdk/a/as;->b:Ljava/lang/String;

    invoke-static {p1}, Lcom/g/gysdk/a/as$a;->c(Lcom/g/gysdk/a/as$a;)Lcom/g/gysdk/a/aq$b;

    move-result-object v0

    iput-object v0, p0, Lcom/g/gysdk/a/as;->d:Lcom/g/gysdk/a/aq$b;

    invoke-static {p1}, Lcom/g/gysdk/a/as$a;->d(Lcom/g/gysdk/a/as$a;)Lcom/g/gysdk/a/aq$b;

    move-result-object v0

    iput-object v0, p0, Lcom/g/gysdk/a/as;->c:Lcom/g/gysdk/a/aq$b;

    invoke-static {p1}, Lcom/g/gysdk/a/as$a;->e(Lcom/g/gysdk/a/as$a;)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/g/gysdk/a/as;->e:[Ljava/lang/String;

    invoke-static {p1}, Lcom/g/gysdk/a/as$a;->f(Lcom/g/gysdk/a/as$a;)Lcom/g/gysdk/a/as$b;

    move-result-object p1

    iput-object p1, p0, Lcom/g/gysdk/a/as;->n:Lcom/g/gysdk/a/as$b;

    return-void
.end method

.method public static a(Ljava/lang/String;J)Lcom/g/gysdk/a/as$a;
    .locals 1

    new-instance v0, Lcom/g/gysdk/a/as$a;

    invoke-direct {v0, p1, p2, p0}, Lcom/g/gysdk/a/as$a;-><init>(JLjava/lang/String;)V

    return-object v0
.end method

.method static synthetic a(Lcom/g/gysdk/a/as;)Lcom/g/gysdk/a/as$b;
    .locals 0

    iget-object p0, p0, Lcom/g/gysdk/a/as;->n:Lcom/g/gysdk/a/as$b;

    return-object p0
.end method

.method static synthetic a(Lcom/g/gysdk/a/as;Ljava/lang/Object;Ljava/lang/Throwable;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/g/gysdk/a/as;->a(Ljava/lang/Object;Ljava/lang/Throwable;)V

    return-void
.end method

.method private a(Ljava/lang/Object;Ljava/lang/Throwable;)V
    .locals 3

    iget-object v0, p0, Lcom/g/gysdk/a/as;->m:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/g/gysdk/a/as;->d:Lcom/g/gysdk/a/aq$b;

    new-instance v1, Lcom/g/gysdk/a/as$2;

    invoke-direct {v1, p0, p1, p2}, Lcom/g/gysdk/a/as$2;-><init>(Lcom/g/gysdk/a/as;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-static {v0, v1, v2}, Lcom/g/gysdk/a/aq;->a(Lcom/g/gysdk/a/aq$b;Ljava/lang/Runnable;Z)V

    return-void
.end method

.method public static a(Ljava/lang/String;)V
    .locals 6

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    :cond_0
    sget-object v0, Lcom/g/gysdk/a/as;->i:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/g/gysdk/a/as;->l:Ljava/util/List;

    invoke-interface {v1, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    sget-object v1, Lcom/g/gysdk/a/as;->k:Ljava/util/ArrayList;

    sget-object v2, Lcom/g/gysdk/a/as;->g:[Lcom/g/gysdk/a/as;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/g/gysdk/a/as;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    iget-object v5, v4, Lcom/g/gysdk/a/as;->e:[Ljava/lang/String;

    invoke-static {v5}, Lcom/g/gysdk/a/as;->a([Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    sget-object v5, Lcom/g/gysdk/a/as;->k:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-interface {p0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/g/gysdk/a/as;

    invoke-direct {v0}, Lcom/g/gysdk/a/as;->f()V

    goto :goto_1

    :cond_3
    :goto_2
    return-void

    :cond_4
    :try_start_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static varargs a([Ljava/lang/String;)Z
    .locals 5

    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p0, v2

    sget-object v4, Lcom/g/gysdk/a/as;->l:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public static b(Ljava/lang/String;)Lcom/g/gysdk/a/as$a;
    .locals 3

    new-instance v0, Lcom/g/gysdk/a/as$a;

    const-wide/16 v1, -0x1

    invoke-direct {v0, v1, v2, p0}, Lcom/g/gysdk/a/as$a;-><init>(JLjava/lang/String;)V

    return-object v0
.end method

.method static synthetic b()Ljava/lang/Object;
    .locals 1

    sget-object v0, Lcom/g/gysdk/a/as;->i:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic c()Ljava/util/ArrayList;
    .locals 1

    sget-object v0, Lcom/g/gysdk/a/as;->k:Ljava/util/ArrayList;

    return-object v0
.end method

.method static synthetic d()Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 1

    sget-object v0, Lcom/g/gysdk/a/as;->j:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object v0
.end method

.method static synthetic e()[Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/g/gysdk/a/as;->f:[Ljava/lang/String;

    return-object v0
.end method

.method private f()V
    .locals 3

    iget-object v0, p0, Lcom/g/gysdk/a/as;->m:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/g/gysdk/a/as;->c:Lcom/g/gysdk/a/aq$b;

    new-instance v1, Lcom/g/gysdk/a/as$1;

    invoke-direct {v1, p0}, Lcom/g/gysdk/a/as$1;-><init>(Lcom/g/gysdk/a/as;)V

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/g/gysdk/a/aq;->a(Lcom/g/gysdk/a/aq$b;Ljava/lang/Runnable;Z)V

    return-void
.end method

.method private g()V
    .locals 5

    iget-wide v0, p0, Lcom/g/gysdk/a/as;->a:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    sget-object v0, Lcom/g/gysdk/a/as;->h:Landroid/os/Handler;

    new-instance v1, Lcom/g/gysdk/a/as$3;

    invoke-direct {v1, p0}, Lcom/g/gysdk/a/as$3;-><init>(Lcom/g/gysdk/a/as;)V

    iget-wide v2, p0, Lcom/g/gysdk/a/as;->a:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method


# virtual methods
.method a()V
    .locals 2

    invoke-direct {p0}, Lcom/g/gysdk/a/as;->g()V

    sget-object v0, Lcom/g/gysdk/a/as;->i:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/g/gysdk/a/as;->e:[Ljava/lang/String;

    invoke-static {v1}, Lcom/g/gysdk/a/as;->a([Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/g/gysdk/a/as;->k:Ljava/util/ArrayList;

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    monitor-exit v0

    return-void

    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-direct {p0}, Lcom/g/gysdk/a/as;->f()V

    return-void

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public a(Ljava/lang/Object;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/g/gysdk/a/as;->a(Ljava/lang/Object;Ljava/lang/Throwable;)V

    return-void
.end method

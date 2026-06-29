.class public Lcom/g/gysdk/a/as$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/g/gysdk/a/as;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private final a:J

.field private final b:Ljava/lang/String;

.field private c:Lcom/g/gysdk/a/aq$b;

.field private d:Lcom/g/gysdk/a/aq$b;

.field private e:[Ljava/lang/String;

.field private f:Lcom/g/gysdk/a/as$b;


# direct methods
.method constructor <init>(JLjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/g/gysdk/a/as$a;->a:J

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "GyWorker-"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/g/gysdk/a/as;->d()Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    :cond_0
    iput-object p3, p0, Lcom/g/gysdk/a/as$a;->b:Ljava/lang/String;

    invoke-static {}, Lcom/g/gysdk/a/as;->e()[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/g/gysdk/a/as$a;->e:[Ljava/lang/String;

    sget-object p1, Lcom/g/gysdk/a/aq$b;->d:Lcom/g/gysdk/a/aq$b;

    iput-object p1, p0, Lcom/g/gysdk/a/as$a;->d:Lcom/g/gysdk/a/aq$b;

    sget-object p1, Lcom/g/gysdk/a/aq$b;->d:Lcom/g/gysdk/a/aq$b;

    iput-object p1, p0, Lcom/g/gysdk/a/as$a;->c:Lcom/g/gysdk/a/aq$b;

    return-void
.end method

.method static synthetic a(Lcom/g/gysdk/a/as$a;)J
    .locals 2

    iget-wide v0, p0, Lcom/g/gysdk/a/as$a;->a:J

    return-wide v0
.end method

.method private a(I)Lcom/g/gysdk/a/aq$b;
    .locals 1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    sget-object p1, Lcom/g/gysdk/a/aq$b;->b:Lcom/g/gysdk/a/aq$b;

    return-object p1

    :cond_0
    if-nez p1, :cond_1

    sget-object p1, Lcom/g/gysdk/a/aq$b;->c:Lcom/g/gysdk/a/aq$b;

    return-object p1

    :cond_1
    sget-object p1, Lcom/g/gysdk/a/aq$b;->d:Lcom/g/gysdk/a/aq$b;

    return-object p1
.end method

.method static synthetic b(Lcom/g/gysdk/a/as$a;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/g/gysdk/a/as$a;->b:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic c(Lcom/g/gysdk/a/as$a;)Lcom/g/gysdk/a/aq$b;
    .locals 0

    iget-object p0, p0, Lcom/g/gysdk/a/as$a;->c:Lcom/g/gysdk/a/aq$b;

    return-object p0
.end method

.method static synthetic d(Lcom/g/gysdk/a/as$a;)Lcom/g/gysdk/a/aq$b;
    .locals 0

    iget-object p0, p0, Lcom/g/gysdk/a/as$a;->d:Lcom/g/gysdk/a/aq$b;

    return-object p0
.end method

.method static synthetic e(Lcom/g/gysdk/a/as$a;)[Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/g/gysdk/a/as$a;->e:[Ljava/lang/String;

    return-object p0
.end method

.method static synthetic f(Lcom/g/gysdk/a/as$a;)Lcom/g/gysdk/a/as$b;
    .locals 0

    iget-object p0, p0, Lcom/g/gysdk/a/as$a;->f:Lcom/g/gysdk/a/as$b;

    return-object p0
.end method


# virtual methods
.method public a(II)Lcom/g/gysdk/a/as$a;
    .locals 0

    invoke-direct {p0, p1}, Lcom/g/gysdk/a/as$a;->a(I)Lcom/g/gysdk/a/aq$b;

    move-result-object p1

    iput-object p1, p0, Lcom/g/gysdk/a/as$a;->d:Lcom/g/gysdk/a/aq$b;

    invoke-direct {p0, p2}, Lcom/g/gysdk/a/as$a;->a(I)Lcom/g/gysdk/a/aq$b;

    move-result-object p1

    iput-object p1, p0, Lcom/g/gysdk/a/as$a;->c:Lcom/g/gysdk/a/aq$b;

    return-object p0
.end method

.method public varargs a([Ljava/lang/String;)Lcom/g/gysdk/a/as$a;
    .locals 5

    if-eqz p1, :cond_3

    array-length v0, p1

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p1, v2

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    invoke-static {}, Lcom/g/gysdk/a/as;->e()[Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    iput-object p1, p0, Lcom/g/gysdk/a/as$a;->e:[Ljava/lang/String;

    return-object p0

    :cond_3
    :goto_1
    invoke-static {}, Lcom/g/gysdk/a/as;->e()[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/g/gysdk/a/as$a;->e:[Ljava/lang/String;

    return-object p0
.end method

.method public a(Lcom/g/gysdk/a/as$b;)V
    .locals 1

    if-eqz p1, :cond_0

    iput-object p1, p0, Lcom/g/gysdk/a/as$a;->f:Lcom/g/gysdk/a/as$b;

    new-instance p1, Lcom/g/gysdk/a/as;

    invoke-direct {p1, p0}, Lcom/g/gysdk/a/as;-><init>(Lcom/g/gysdk/a/as$a;)V

    invoke-virtual {p1}, Lcom/g/gysdk/a/as;->a()V

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "callback==null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

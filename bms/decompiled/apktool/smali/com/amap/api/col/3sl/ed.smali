.class public final Lcom/amap/api/col/3sl/ed;
.super Ljava/lang/Object;
.source "OverlayerStrategy.java"

# interfaces
.implements Lcom/amap/api/col/3sl/eb;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3sl/ed$a;
    }
.end annotation


# static fields
.field private static a:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/amap/api/col/3sl/ed$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 32
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/amap/api/col/3sl/ed;->a:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(ILjava/lang/String;Ljava/lang/String;I)V
    .locals 3

    const-string v0, " counter "

    if-nez p0, :cond_0

    .line 81
    invoke-static {}, Lcom/amap/api/col/3sl/dy;->a()Lcom/amap/api/col/3sl/it;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/3sl/je;->a(Lcom/amap/api/col/3sl/it;)Lcom/amap/api/col/3sl/je;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 82
    invoke-static {p1, v2}, Lcom/amap/api/col/3sl/jd;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/amap/api/col/3sl/jd;

    move-result-object v2

    .line 81
    invoke-virtual {v1, v2}, Lcom/amap/api/col/3sl/je;->a(Lcom/amap/api/col/3sl/jd;)V

    goto :goto_0

    .line 84
    :cond_0
    invoke-static {}, Lcom/amap/api/col/3sl/dy;->a()Lcom/amap/api/col/3sl/it;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/3sl/je;->a(Lcom/amap/api/col/3sl/it;)Lcom/amap/api/col/3sl/je;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 85
    invoke-static {p1, v2}, Lcom/amap/api/col/3sl/jd;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/amap/api/col/3sl/jd;

    move-result-object v2

    .line 84
    invoke-virtual {v1, v2}, Lcom/amap/api/col/3sl/je;->a(Lcom/amap/api/col/3sl/jd;)V

    .line 88
    :goto_0
    sget-boolean v1, Lcom/amap/api/col/3sl/dz;->b:Z

    if-eqz v1, :cond_1

    .line 89
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p1, p2}, Lcom/amap/api/col/3sl/ed;->c(ILjava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method private static b(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 36
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ""

    if-nez p1, :cond_0

    move-object p1, p0

    :cond_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p2, :cond_1

    move-object p2, p0

    :cond_1
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static c(ILjava/lang/String;Ljava/lang/String;)V
    .locals 2

    const-string v0, " "

    const-string v1, "linklog"

    if-nez p0, :cond_0

    .line 96
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 98
    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 5

    :try_start_0
    sget-object v0, Lcom/amap/api/col/3sl/ed;->a:Ljava/util/Map;

    .line 66
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 67
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/col/3sl/ed$a;

    if-eqz v1, :cond_0

    .line 69
    iget v2, v1, Lcom/amap/api/col/3sl/ed$a;->c:I

    iget-object v3, v1, Lcom/amap/api/col/3sl/ed$a;->a:Ljava/lang/String;

    iget-object v4, v1, Lcom/amap/api/col/3sl/ed$a;->b:Ljava/lang/String;

    iget-object v1, v1, Lcom/amap/api/col/3sl/ed$a;->d:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    invoke-static {v2, v3, v4, v1}, Lcom/amap/api/col/3sl/ed;->a(ILjava/lang/String;Ljava/lang/String;I)V

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/amap/api/col/3sl/ed;->a:Ljava/util/Map;

    .line 72
    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 73
    invoke-static {}, Lcom/amap/api/col/3sl/dy;->a()Lcom/amap/api/col/3sl/it;

    move-result-object v0

    invoke-static {v0}, Lcom/amap/api/col/3sl/je;->a(Lcom/amap/api/col/3sl/it;)Lcom/amap/api/col/3sl/je;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/je;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public final a(ILjava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 43
    :try_start_0
    invoke-static {p1, p2, p3}, Lcom/amap/api/col/3sl/ed;->b(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/amap/api/col/3sl/ed;->a:Ljava/util/Map;

    .line 46
    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/col/3sl/ed$a;

    if-nez v1, :cond_0

    .line 48
    new-instance v1, Lcom/amap/api/col/3sl/ed$a;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/amap/api/col/3sl/ed$a;-><init>(Lcom/amap/api/col/3sl/ed;ILjava/lang/String;Ljava/lang/String;)V

    sget-object p1, Lcom/amap/api/col/3sl/ed;->a:Ljava/util/Map;

    .line 49
    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    :cond_0
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/ed$a;->a()I

    move-result p1

    const/16 p2, 0x64

    if-le p1, p2, :cond_1

    .line 53
    iget p1, v1, Lcom/amap/api/col/3sl/ed$a;->c:I

    iget-object p2, v1, Lcom/amap/api/col/3sl/ed$a;->a:Ljava/lang/String;

    iget-object p3, v1, Lcom/amap/api/col/3sl/ed$a;->b:Ljava/lang/String;

    iget-object v1, v1, Lcom/amap/api/col/3sl/ed$a;->d:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    invoke-static {p1, p2, p3, v1}, Lcom/amap/api/col/3sl/ed;->a(ILjava/lang/String;Ljava/lang/String;I)V

    sget-object p1, Lcom/amap/api/col/3sl/ed;->a:Ljava/util/Map;

    .line 55
    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

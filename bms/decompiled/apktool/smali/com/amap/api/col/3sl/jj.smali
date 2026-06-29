.class public Lcom/amap/api/col/3sl/jj;
.super Ljava/lang/Object;
.source "AdiuManager.java"


# static fields
.field private static a:Lcom/amap/api/col/3sl/jj;


# instance fields
.field private final b:Landroid/content/Context;

.field private final c:Ljava/lang/String;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/jj;->b:Landroid/content/Context;

    const-string p1, "RYW1hcF9kZXZpY2VfYWRpdQ"

    .line 29
    invoke-static {p1}, Lcom/amap/api/col/3sl/iu;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/amap/api/col/3sl/jq;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/jj;->c:Ljava/lang/String;

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/amap/api/col/3sl/jj;
    .locals 2

    sget-object v0, Lcom/amap/api/col/3sl/jj;->a:Lcom/amap/api/col/3sl/jj;

    if-nez v0, :cond_1

    const-class v0, Lcom/amap/api/col/3sl/jj;

    .line 39
    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/amap/api/col/3sl/jj;->a:Lcom/amap/api/col/3sl/jj;

    if-nez v1, :cond_0

    .line 41
    new-instance v1, Lcom/amap/api/col/3sl/jj;

    invoke-direct {v1, p0}, Lcom/amap/api/col/3sl/jj;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/amap/api/col/3sl/jj;->a:Lcom/amap/api/col/3sl/jj;

    .line 43
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :goto_0
    sget-object p0, Lcom/amap/api/col/3sl/jj;->a:Lcom/amap/api/col/3sl/jj;

    return-object p0
.end method


# virtual methods
.method public final declared-synchronized a()V
    .locals 1

    monitor-enter p0

    .line 55
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/3sl/il;->c()Lcom/amap/api/col/3sl/il$a;

    move-result-object v0

    if-nez v0, :cond_0

    .line 56
    invoke-static {}, Lcom/amap/api/col/3sl/jn;->a()Lcom/amap/api/col/3sl/il$a;

    move-result-object v0

    invoke-static {v0}, Lcom/amap/api/col/3sl/il;->a(Lcom/amap/api/col/3sl/il$a;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 60
    :cond_0
    monitor-exit p0

    return-void

    .line 61
    :catchall_0
    monitor-exit p0

    return-void
.end method

.method public final a(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/jj;->b:Landroid/content/Context;

    .line 107
    invoke-static {v0}, Lcom/amap/api/col/3sl/jk;->a(Landroid/content/Context;)Lcom/amap/api/col/3sl/jk;

    move-result-object v0

    iget-object v1, p0, Lcom/amap/api/col/3sl/jj;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/jk;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/jj;->b:Landroid/content/Context;

    .line 108
    invoke-static {v0}, Lcom/amap/api/col/3sl/jk;->a(Landroid/content/Context;)Lcom/amap/api/col/3sl/jk;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/jk;->b(Ljava/lang/String;)V

    return-void
.end method

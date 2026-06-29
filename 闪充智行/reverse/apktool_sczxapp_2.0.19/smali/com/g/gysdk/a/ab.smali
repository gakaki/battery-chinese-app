.class public Lcom/g/gysdk/a/ab;
.super Landroid/content/ContextWrapper;


# static fields
.field private static volatile a:Landroid/content/Context;


# instance fields
.field private final b:Lcom/g/gysdk/a/aa;


# direct methods
.method private constructor <init>(Landroid/content/Context;Lcom/g/gysdk/a/aa;)V
    .locals 1

    instance-of v0, p1, Landroid/app/Application;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    :goto_0
    invoke-direct {p0, p1}, Landroid/content/ContextWrapper;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/g/gysdk/a/ab;->b:Lcom/g/gysdk/a/aa;

    return-void
.end method

.method public static a()Landroid/content/Context;
    .locals 5

    sget-object v0, Lcom/g/gysdk/a/ab;->a:Landroid/content/Context;

    if-nez v0, :cond_2

    const-class v0, Lcom/g/gysdk/a/ab;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/g/gysdk/a/ab;->a:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v1, :cond_0

    :try_start_1
    invoke-static {}, Lcom/g/gysdk/a/d;->c()Landroid/content/Context;

    move-result-object v1

    const-string v2, "connectivity"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/ConnectivityManager;

    if-eqz v2, :cond_0

    new-instance v3, Lcom/g/gysdk/a/ab;

    new-instance v4, Lcom/g/gysdk/a/aa;

    invoke-direct {v4, v2}, Lcom/g/gysdk/a/aa;-><init>(Landroid/net/ConnectivityManager;)V

    invoke-direct {v3, v1, v4}, Lcom/g/gysdk/a/ab;-><init>(Landroid/content/Context;Lcom/g/gysdk/a/aa;)V

    sput-object v3, Lcom/g/gysdk/a/ab;->a:Landroid/content/Context;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    :try_start_2
    const-string v2, "ctx"

    invoke-static {v2, v1}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    sget-object v1, Lcom/g/gysdk/a/ab;->a:Landroid/content/Context;

    if-nez v1, :cond_1

    invoke-static {}, Lcom/g/gysdk/a/d;->c()Landroid/content/Context;

    move-result-object v1

    sput-object v1, Lcom/g/gysdk/a/ab;->a:Landroid/content/Context;

    :cond_1
    monitor-exit v0

    goto :goto_1

    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1

    :cond_2
    :goto_1
    sget-object v0, Lcom/g/gysdk/a/ab;->a:Landroid/content/Context;

    return-object v0
.end method

.method static b()V
    .locals 1

    sget-object v0, Lcom/g/gysdk/a/ab;->a:Landroid/content/Context;

    instance-of v0, v0, Lcom/g/gysdk/a/ab;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/g/gysdk/a/ab;->a:Landroid/content/Context;

    check-cast v0, Lcom/g/gysdk/a/ab;

    iget-object v0, v0, Lcom/g/gysdk/a/ab;->b:Lcom/g/gysdk/a/aa;

    invoke-virtual {v0}, Lcom/g/gysdk/a/aa;->a()V

    :cond_0
    return-void
.end method


# virtual methods
.method public getApplicationContext()Landroid/content/Context;
    .locals 0

    return-object p0
.end method

.method public getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    const-string v0, "connectivity"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p1, p0, Lcom/g/gysdk/a/ab;->b:Lcom/g/gysdk/a/aa;

    return-object p1

    :cond_0
    invoke-super {p0, p1}, Landroid/content/ContextWrapper;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

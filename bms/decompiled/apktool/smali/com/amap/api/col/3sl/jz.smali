.class public final Lcom/amap/api/col/3sl/jz;
.super Ljava/lang/Object;
.source "CrashManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3sl/jz$a;
    }
.end annotation


# instance fields
.field private a:Lcom/amap/api/col/3sl/it;


# direct methods
.method private constructor <init>(Lcom/amap/api/col/3sl/it;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3sl/jz;->a:Lcom/amap/api/col/3sl/it;

    return-void
.end method

.method public static a(Lcom/amap/api/col/3sl/it;)Lcom/amap/api/col/3sl/jz;
    .locals 3

    .line 1
    sget-object v0, Lcom/amap/api/col/3sl/jz$a;->a:Ljava/util/Map;

    invoke-virtual {p0}, Lcom/amap/api/col/3sl/it;->a()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    .line 2
    sget-object v0, Lcom/amap/api/col/3sl/jz$a;->a:Ljava/util/Map;

    invoke-virtual {p0}, Lcom/amap/api/col/3sl/it;->a()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/amap/api/col/3sl/jz;

    invoke-direct {v2, p0}, Lcom/amap/api/col/3sl/jz;-><init>(Lcom/amap/api/col/3sl/it;)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    :cond_0
    sget-object v0, Lcom/amap/api/col/3sl/jz$a;->a:Ljava/util/Map;

    invoke-virtual {p0}, Lcom/amap/api/col/3sl/it;->a()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/amap/api/col/3sl/jz;

    return-object p0
.end method


# virtual methods
.method public final a(Landroid/content/Context;ZZ)V
    .locals 3

    iget-object v0, p0, Lcom/amap/api/col/3sl/jz;->a:Lcom/amap/api/col/3sl/it;

    .line 1
    invoke-static {p2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    const-string v2, "sckey"

    invoke-static {p1, v0, v2, v1}, Lcom/amap/api/col/3sl/kc;->a(Landroid/content/Context;Lcom/amap/api/col/3sl/it;Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/amap/api/col/3sl/jz;->a:Lcom/amap/api/col/3sl/it;

    .line 3
    invoke-static {p3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p3

    const-string v0, "scisf"

    invoke-static {p1, p2, v0, p3}, Lcom/amap/api/col/3sl/kc;->a(Landroid/content/Context;Lcom/amap/api/col/3sl/it;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public final a(Landroid/content/Context;)Z
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/jz;->a:Lcom/amap/api/col/3sl/it;

    const-string v1, "sckey"

    .line 1
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/kc;->a(Landroid/content/Context;Lcom/amap/api/col/3sl/it;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 3
    :try_start_0
    invoke-static {p1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    const/4 p1, 0x0

    return p1
.end method

.method public final b(Landroid/content/Context;)Z
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/jz;->a:Lcom/amap/api/col/3sl/it;

    const-string v1, "scisf"

    .line 1
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/kc;->a(Landroid/content/Context;Lcom/amap/api/col/3sl/it;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 3
    :try_start_0
    invoke-static {p1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    const/4 p1, 0x1

    return p1
.end method

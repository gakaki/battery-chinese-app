.class public Lcom/g/gysdk/a/k;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/g/gysdk/a/k$a;
    }
.end annotation


# instance fields
.field private final a:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final b:Lcom/g/gysdk/a/l;


# direct methods
.method private constructor <init>()V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/g/gysdk/a/k;->a:Ljava/util/Map;

    new-instance v1, Lcom/g/gysdk/a/l$a;

    invoke-direct {v1}, Lcom/g/gysdk/a/l$a;-><init>()V

    const-string v2, "gysdk"

    invoke-virtual {v1, v2}, Lcom/g/gysdk/a/l$a;->b(Ljava/lang/String;)Lcom/g/gysdk/a/l$a;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "gy.cs"

    invoke-static {v4}, Lcom/g/gysdk/a/aj;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "/api.php?format=json&t=1"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/g/gysdk/a/l$a;->a(Ljava/lang/String;)Lcom/g/gysdk/a/l$a;

    move-result-object v1

    const-string v3, "GY-3.2.0.0"

    invoke-virtual {v1, v3}, Lcom/g/gysdk/a/l$a;->e(Ljava/lang/String;)Lcom/g/gysdk/a/l$a;

    move-result-object v1

    sget-object v3, Lcom/g/gysdk/a/d;->e:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/g/gysdk/a/l$a;->c(Ljava/lang/String;)Lcom/g/gysdk/a/l$a;

    move-result-object v1

    sget-object v3, Lcom/g/gysdk/a/d;->h:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/g/gysdk/a/l$a;->d(Ljava/lang/String;)Lcom/g/gysdk/a/l$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/g/gysdk/a/l$a;->a()Lcom/g/gysdk/a/l;

    move-result-object v1

    iput-object v1, p0, Lcom/g/gysdk/a/k;->b:Lcom/g/gysdk/a/l;

    sget-object v1, Lcom/g/gysdk/a/d;->b:Landroid/content/Context;

    invoke-static {v1, v2}, Lcom/g/gysdk/a/j;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    :cond_0
    return-void
.end method

.method synthetic constructor <init>(Lcom/g/gysdk/a/k$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/g/gysdk/a/k;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/g/gysdk/a/k;)Lcom/g/gysdk/a/l;
    .locals 0

    iget-object p0, p0, Lcom/g/gysdk/a/k;->b:Lcom/g/gysdk/a/l;

    return-object p0
.end method

.method public static a()V
    .locals 4

    :try_start_0
    invoke-static {}, Lcom/g/gysdk/a/k$a;->a()Lcom/g/gysdk/a/k;

    move-result-object v0

    iget-object v1, v0, Lcom/g/gysdk/a/k;->b:Lcom/g/gysdk/a/l;

    invoke-static {}, Lcom/g/gysdk/a/k;->g()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/g/gysdk/a/l;->a(J)V

    iget-object v1, v0, Lcom/g/gysdk/a/k;->b:Lcom/g/gysdk/a/l;

    new-instance v2, Lcom/g/gysdk/a/k$1;

    invoke-direct {v2, v0}, Lcom/g/gysdk/a/k$1;-><init>(Lcom/g/gysdk/a/k;)V

    invoke-virtual {v1, v2}, Lcom/g/gysdk/a/l;->a(Lcom/g/gysdk/a/m;)V

    sget-object v1, Lcom/g/gysdk/a/d;->b:Landroid/content/Context;

    iget-object v2, v0, Lcom/g/gysdk/a/k;->b:Lcom/g/gysdk/a/l;

    invoke-static {v1, v2}, Lcom/g/gysdk/a/j;->a(Landroid/content/Context;Lcom/g/gysdk/a/l;)Ljava/util/Map;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v2, v0, Lcom/g/gysdk/a/k;->a:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->clear()V

    iget-object v0, v0, Lcom/g/gysdk/a/k;->a:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    const-string v1, "dyc update error"

    invoke-static {v1, v0}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static b()J
    .locals 2

    :try_start_0
    invoke-static {}, Lcom/g/gysdk/a/k$a;->a()Lcom/g/gysdk/a/k;

    move-result-object v0

    iget-object v0, v0, Lcom/g/gysdk/a/k;->a:Ljava/util/Map;

    const-string v1, "sdk.gy.offline.data.max"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    :catchall_0
    move-exception v0

    const-string v1, "sdk.gy.offline.data.max error"

    invoke-static {v1, v0}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    const-wide/16 v0, 0x7d0

    return-wide v0
.end method

.method static synthetic b(Lcom/g/gysdk/a/k;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lcom/g/gysdk/a/k;->a:Ljava/util/Map;

    return-object p0
.end method

.method public static c()J
    .locals 2

    :try_start_0
    invoke-static {}, Lcom/g/gysdk/a/k$a;->a()Lcom/g/gysdk/a/k;

    move-result-object v0

    iget-object v0, v0, Lcom/g/gysdk/a/k;->a:Ljava/util/Map;

    const-string v1, "sdk.gy.register.interval"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    :catchall_0
    move-exception v0

    const-string v1, "sdk.gy.register.interval error"

    invoke-static {v1, v0}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    const-wide/32 v0, 0x15180

    return-wide v0
.end method

.method public static d()Z
    .locals 2

    :try_start_0
    invoke-static {}, Lcom/g/gysdk/a/k$a;->a()Lcom/g/gysdk/a/k;

    move-result-object v0

    iget-object v0, v0, Lcom/g/gysdk/a/k;->a:Ljava/util/Map;

    const-string v1, "sdk.gy.prelogin.enable"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception v0

    const-string v1, "sdk.gy.prelogin.enable error"

    invoke-static {v1, v0}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public static e()J
    .locals 2

    :try_start_0
    invoke-static {}, Lcom/g/gysdk/a/k$a;->a()Lcom/g/gysdk/a/k;

    move-result-object v0

    iget-object v0, v0, Lcom/g/gysdk/a/k;->a:Ljava/util/Map;

    const-string v1, "sdk.gy.prelogin.interval"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    :catchall_0
    move-exception v0

    const-string v1, "sdk.gy.prelogin.interval error"

    invoke-static {v1, v0}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    const-wide/32 v0, 0x15180

    return-wide v0
.end method

.method static synthetic f()J
    .locals 2

    invoke-static {}, Lcom/g/gysdk/a/k;->g()J

    move-result-wide v0

    return-wide v0
.end method

.method private static g()J
    .locals 2

    :try_start_0
    invoke-static {}, Lcom/g/gysdk/a/k$a;->a()Lcom/g/gysdk/a/k;

    move-result-object v0

    iget-object v0, v0, Lcom/g/gysdk/a/k;->a:Ljava/util/Map;

    const-string v1, "sdk.gy.config.interval"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    :catchall_0
    move-exception v0

    const-string v1, "sdk.gy.config.interval error"

    invoke-static {v1, v0}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    const-wide/32 v0, 0x2932e00

    return-wide v0
.end method

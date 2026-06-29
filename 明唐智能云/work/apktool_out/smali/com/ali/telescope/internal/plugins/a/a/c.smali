.class public Lcom/ali/telescope/internal/plugins/a/a/c;
.super Ljava/lang/Object;
.source "SPHook.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/app/Application;)V
    .locals 3

    .line 22
    invoke-virtual {p1}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.tmall.wireless"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 24
    :try_start_0
    const-class v0, Landroid/content/ContextWrapper;

    const-string v1, "mBase"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 25
    invoke-static {p1, v0}, Lcom/ali/telescope/internal/plugins/a/b;->a(Ljava/lang/Object;Ljava/lang/reflect/Field;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    .line 26
    invoke-static {v1}, Lcom/ali/telescope/internal/plugins/a/a/b;->a(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v2

    .line 27
    invoke-static {p1, v0, v1, v2}, Lcom/ali/telescope/internal/plugins/a/b;->a(Ljava/lang/Object;Ljava/lang/reflect/Field;Ljava/lang/Object;Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 29
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 33
    :cond_0
    :goto_0
    new-instance v0, Lcom/ali/telescope/internal/plugins/a/a/c$1;

    invoke-direct {v0, p0}, Lcom/ali/telescope/internal/plugins/a/a/c$1;-><init>(Lcom/ali/telescope/internal/plugins/a/a/c;)V

    invoke-virtual {p1, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    return-void
.end method

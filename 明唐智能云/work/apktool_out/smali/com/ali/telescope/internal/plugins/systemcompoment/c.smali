.class public Lcom/ali/telescope/internal/plugins/systemcompoment/c;
.super Ljava/lang/Object;
.source "HandlerReplaceHook.java"

# interfaces
.implements Lcom/ali/telescope/internal/plugins/systemcompoment/d;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/app/Application;Lcom/ali/telescope/internal/plugins/systemcompoment/f;)Z
    .locals 8

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 23
    :try_start_0
    invoke-static {}, Lcom/ali/telescope/internal/plugins/b;->d()V

    const-string v2, "android.app.ActivityThread"

    .line 24
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    new-array v3, v1, [Ljava/lang/Class;

    .line 25
    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    .line 26
    invoke-static {v2}, Lcom/ali/telescope/util/AccessibleEnlarger;->enlargeClass(Ljava/lang/Class;)V

    .line 27
    invoke-static {v3}, Lcom/ali/telescope/util/AccessibleEnlarger;->enlargeMethod(Ljava/lang/Object;)V

    const-string v3, "com.ali.telescope.internal.plugins.systemcompoment.FakeActivityThread"

    .line 28
    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 29
    invoke-virtual {v3}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v3

    const-string v4, "android.app.ActivityThread$H"

    .line 31
    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 32
    invoke-virtual {v4}, Ljava/lang/Class;->getDeclaredConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object v5

    .line 33
    invoke-static {v4}, Lcom/ali/telescope/util/AccessibleEnlarger;->enlargeClass(Ljava/lang/Class;)V

    .line 34
    array-length v4, v5

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v4, :cond_0

    aget-object v7, v5, v6

    .line 35
    invoke-static {v7}, Lcom/ali/telescope/util/AccessibleEnlarger;->enlargeMethod(Ljava/lang/Object;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_0
    const-string v4, "currentActivityThread"

    new-array v5, v1, [Ljava/lang/Class;

    .line 40
    invoke-virtual {v2, v4, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 41
    invoke-virtual {v4, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    const/4 v5, 0x0

    new-array v6, v1, [Ljava/lang/Object;

    .line 42
    invoke-virtual {v4, v5, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    const-string v5, "mH"

    .line 44
    invoke-virtual {v2, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 45
    invoke-virtual {v2, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 46
    invoke-static {v2}, Lcom/ali/telescope/util/AccessibleEnlarger;->enlargeField(Ljava/lang/reflect/Field;)V

    .line 47
    invoke-virtual {v2, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    const-string v6, "com.ali.telescope.internal.plugins.systemcompoment.FakeActivityThread$FakeActivityThread$H"

    .line 50
    invoke-static {v6}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v6

    .line 51
    invoke-virtual {v6}, Ljava/lang/Class;->getDeclaredConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object v6

    .line 52
    aget-object v6, v6, v1

    const/4 v7, 0x5

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v3, v7, v1

    aput-object v5, v7, v0

    const/4 v3, 0x2

    aput-object p1, v7, v3

    const/4 p1, 0x3

    aput-object v4, v7, p1

    const/4 p1, 0x4

    aput-object p2, v7, p1

    invoke-virtual {v6, v7}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 53
    invoke-virtual {v2, v4, p1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 56
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v0, 0x0

    :goto_1
    return v0
.end method

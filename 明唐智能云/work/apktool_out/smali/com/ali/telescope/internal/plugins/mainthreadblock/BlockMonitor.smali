.class public Lcom/ali/telescope/internal/plugins/mainthreadblock/BlockMonitor;
.super Ljava/lang/Object;
.source "BlockMonitor.java"


# static fields
.field private static isInit:Z


# direct methods
.method public static a(Landroid/content/Context;IIILjava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;)V
    .locals 11

    .line 25
    :try_start_0
    sget-boolean v0, Lcom/ali/telescope/internal/plugins/mainthreadblock/BlockMonitor;->isInit:Z

    if-nez v0, :cond_0

    .line 26
    invoke-static {}, Lcom/ali/telescope/internal/plugins/b;->d()V

    .line 27
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->getQueue()Landroid/os/MessageQueue;

    move-result-object v0

    .line 28
    const-class v1, Landroid/os/MessageQueue;

    const-string v2, "mPtr"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    .line 29
    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 30
    invoke-virtual {v1, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    .line 31
    const-class v0, Landroid/os/MessageQueue;

    const-string v1, "nativePollOnce"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Class;

    const/4 v4, 0x0

    sget-object v7, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v7, v3, v4

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, v2

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    .line 33
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-static {}, Lcom/ali/telescope/internal/plugins/mainthreadblock/BlockMonitor;->isArt()Z

    move-result v4

    move v8, p1

    move v9, p2

    move v10, p3

    invoke-static/range {v3 .. v10}, Lcom/ali/telescope/internal/plugins/mainthreadblock/BlockMonitor;->nativeInit(IZJLjava/lang/Object;III)V

    .line 35
    invoke-static/range {p4 .. p7}, Lcom/ali/telescope/internal/plugins/mainthreadblock/BlockMonitor;->sampleRegister(Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;)V

    .line 37
    sput-boolean v2, Lcom/ali/telescope/internal/plugins/mainthreadblock/BlockMonitor;->isInit:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 41
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method private static isArt()Z
    .locals 2

    const-string v0, "java.vm.version"

    .line 50
    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "2"

    .line 51
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static native nativeInit(IZJLjava/lang/Object;III)V
.end method

.method static native sampleRegister(Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;)V
.end method

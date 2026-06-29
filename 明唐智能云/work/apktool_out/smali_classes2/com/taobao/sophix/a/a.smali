.class public Lcom/taobao/sophix/a/a;
.super Ljava/lang/Object;
.source "Sophix"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# static fields
.field private static e:Lcom/taobao/sophix/a/a;


# instance fields
.field private volatile a:Z

.field private volatile b:Z

.field private volatile c:I

.field private d:Ljava/lang/Thread$UncaughtExceptionHandler;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 18
    new-instance v0, Lcom/taobao/sophix/a/a;

    invoke-direct {v0}, Lcom/taobao/sophix/a/a;-><init>()V

    sput-object v0, Lcom/taobao/sophix/a/a;->e:Lcom/taobao/sophix/a/a;

    return-void
.end method

.method private constructor <init>()V
    .locals 3

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 52
    iput-boolean v0, p0, Lcom/taobao/sophix/a/a;->b:Z

    .line 53
    iput-boolean v0, p0, Lcom/taobao/sophix/a/a;->a:Z

    .line 54
    sget-object v1, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    const-string v2, "happ_crash_num"

    invoke-static {v1, v2, v0}, Lcom/taobao/sophix/e/i;->a(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/taobao/sophix/a/a;->c:I

    .line 55
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/sophix/a/a;->d:Ljava/lang/Thread$UncaughtExceptionHandler;

    return-void
.end method

.method public static a(Z)V
    .locals 7

    .line 21
    sget-object v0, Lcom/taobao/sophix/a/a;->e:Lcom/taobao/sophix/a/a;

    iget-boolean v0, v0, Lcom/taobao/sophix/a/a;->b:Z

    if-ne p0, v0, :cond_0

    return-void

    .line 26
    :cond_0
    sget-object v0, Lcom/taobao/sophix/a/a;->e:Lcom/taobao/sophix/a/a;

    iput-boolean p0, v0, Lcom/taobao/sophix/a/a;->b:Z

    const/4 v0, 0x2

    const-string v1, "CrashHandler"

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz p0, :cond_1

    .line 28
    sget-object p0, Lcom/taobao/sophix/a/a;->e:Lcom/taobao/sophix/a/a;

    invoke-static {p0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    new-array p0, v0, [Ljava/lang/Object;

    const-string v0, "crash number"

    aput-object v0, p0, v3

    .line 29
    sget-object v0, Lcom/taobao/sophix/a/a;->e:Lcom/taobao/sophix/a/a;

    iget v0, v0, Lcom/taobao/sophix/a/a;->c:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, p0, v2

    const-string v0, "set"

    invoke-static {v1, v0, p0}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_5

    .line 31
    :cond_1
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object p0

    const/4 v4, 0x6

    new-array v4, v4, [Ljava/lang/Object;

    const-string v5, "current"

    aput-object v5, v4, v3

    const-string v5, "null"

    if-nez p0, :cond_2

    move-object v6, v5

    goto :goto_0

    .line 32
    :cond_2
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_0
    aput-object v6, v4, v2

    const-string v6, "sophix"

    aput-object v6, v4, v0

    const/4 v0, 0x3

    sget-object v6, Lcom/taobao/sophix/a/a;->e:Lcom/taobao/sophix/a/a;

    if-nez v6, :cond_3

    move-object v6, v5

    goto :goto_1

    .line 33
    :cond_3
    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_1
    aput-object v6, v4, v0

    const/4 v0, 0x4

    const-string v6, "origin"

    aput-object v6, v4, v0

    const/4 v0, 0x5

    sget-object v6, Lcom/taobao/sophix/a/a;->e:Lcom/taobao/sophix/a/a;

    if-nez v6, :cond_4

    :goto_2
    move-object v6, v5

    goto :goto_3

    :cond_4
    iget-object v6, v6, Lcom/taobao/sophix/a/a;->d:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-nez v6, :cond_5

    goto :goto_2

    .line 34
    :cond_5
    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_3
    aput-object v6, v4, v0

    const-string v0, "handlers"

    .line 32
    invoke-static {v1, v0, v4}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 35
    sget-object v0, Lcom/taobao/sophix/a/a;->e:Lcom/taobao/sophix/a/a;

    if-ne p0, v0, :cond_7

    new-array p0, v2, [Ljava/lang/Object;

    .line 37
    iget-object v0, v0, Lcom/taobao/sophix/a/a;->d:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-nez v0, :cond_6

    goto :goto_4

    :cond_6
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_4
    aput-object v5, p0, v3

    const-string v0, "handler"

    const-string v1, "recove"

    invoke-static {v0, v1, p0}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 38
    sget-object p0, Lcom/taobao/sophix/a/a;->e:Lcom/taobao/sophix/a/a;

    iget-object p0, p0, Lcom/taobao/sophix/a/a;->d:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-static {p0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    :cond_7
    :goto_5
    return-void
.end method

.method public static a()Z
    .locals 1

    .line 44
    sget-object v0, Lcom/taobao/sophix/a/a;->e:Lcom/taobao/sophix/a/a;

    iget-boolean v0, v0, Lcom/taobao/sophix/a/a;->b:Z

    return v0
.end method

.method public static b()Z
    .locals 1

    .line 48
    sget-object v0, Lcom/taobao/sophix/a/a;->e:Lcom/taobao/sophix/a/a;

    iget-boolean v0, v0, Lcom/taobao/sophix/a/a;->a:Z

    return v0
.end method


# virtual methods
.method public uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 6

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "CrashHandler"

    const-string v3, "crash happend"

    .line 60
    invoke-static {v2, v3, v1}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 61
    sget-object v1, Lcom/taobao/sophix/a/a;->e:Lcom/taobao/sophix/a/a;

    iget-boolean v1, v1, Lcom/taobao/sophix/a/a;->b:Z

    if-eqz v1, :cond_1

    .line 62
    instance-of v1, p2, Ljava/lang/OutOfMemoryError;

    if-nez v1, :cond_0

    const/4 v1, 0x1

    .line 63
    iput-boolean v1, p0, Lcom/taobao/sophix/a/a;->a:Z

    .line 64
    iget v3, p0, Lcom/taobao/sophix/a/a;->c:I

    add-int/2addr v3, v1

    iput v3, p0, Lcom/taobao/sophix/a/a;->c:I

    .line 65
    sget-object v3, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    iget v4, p0, Lcom/taobao/sophix/a/a;->c:I

    const-string v5, "happ_crash_num"

    invoke-static {v3, v5, v4}, Lcom/taobao/sophix/e/i;->b(Landroid/content/Context;Ljava/lang/String;I)V

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const-string v4, "crashNum"

    aput-object v4, v3, v0

    .line 66
    iget v4, p0, Lcom/taobao/sophix/a/a;->c:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v1

    const-string v1, "crash is found"

    invoke-static {v2, v1, v3}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 68
    :cond_0
    invoke-static {v0}, Lcom/taobao/sophix/a/a;->a(Z)V

    .line 70
    :cond_1
    iget-object v0, p0, Lcom/taobao/sophix/a/a;->d:Ljava/lang/Thread$UncaughtExceptionHandler;

    invoke-interface {v0, p1, p2}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    return-void
.end method

.class public Lcom/alibaba/sdk/android/man/crashreporter/a/b/b;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static a:Ljava/util/concurrent/locks/Lock;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 16
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    sput-object v0, Lcom/alibaba/sdk/android/man/crashreporter/a/b/b;->a:Ljava/util/concurrent/locks/Lock;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/util/Map;)Ljava/lang/String;
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Thread;",
            "[",
            "Ljava/lang/StackTraceElement;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 22
    sget-object v0, Lcom/alibaba/sdk/android/man/crashreporter/a/b/b;->a:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    const-string v1, ""

    if-eqz p1, :cond_d

    .line 26
    :try_start_0
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 29
    invoke-static {}, Lcom/alibaba/sdk/android/man/crashreporter/MotuCrashReporter;->getInstance()Lcom/alibaba/sdk/android/man/crashreporter/MotuCrashReporter;

    move-result-object v2

    invoke-virtual {v2}, Lcom/alibaba/sdk/android/man/crashreporter/MotuCrashReporter;->getConfigure()Lcom/alibaba/sdk/android/man/crashreporter/ReporterConfigure;

    move-result-object v2

    const/16 v3, 0xf

    if-eqz v2, :cond_1

    .line 31
    iget v3, v2, Lcom/alibaba/sdk/android/man/crashreporter/ReporterConfigure;->enableMaxThreadNumber:I

    .line 32
    iget v2, v2, Lcom/alibaba/sdk/android/man/crashreporter/ReporterConfigure;->enableMaxThreadStackTraceNumber:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v3, :cond_0

    .line 100
    sget-object v0, Lcom/alibaba/sdk/android/man/crashreporter/a/b/b;->a:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object v1

    :cond_0
    move/from16 v18, v3

    move v3, v2

    move/from16 v2, v18

    goto :goto_0

    :cond_1
    const/16 v2, 0xf

    .line 39
    :goto_0
    :try_start_1
    invoke-interface/range {p1 .. p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v6, 0x0

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_c

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map$Entry;

    if-eqz v7, :cond_a

    .line 41
    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Thread;

    if-eqz v8, :cond_a

    .line 43
    invoke-virtual {v8}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_2

    const-string v10, "ANR-WatchDog"

    .line 44
    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2

    goto :goto_1

    .line 47
    :cond_2
    invoke-virtual {v8}, Ljava/lang/Thread;->getPriority()I

    move-result v10

    .line 48
    invoke-virtual {v8}, Ljava/lang/Thread;->getId()J

    move-result-wide v11

    .line 50
    invoke-virtual {v8}, Ljava/lang/Thread;->getState()Ljava/lang/Thread$State;

    move-result-object v13

    if-eqz v13, :cond_3

    .line 52
    invoke-virtual {v13}, Ljava/lang/Thread$State;->name()Ljava/lang/String;

    move-result-object v13

    goto :goto_2

    :cond_3
    move-object v13, v1

    .line 55
    :goto_2
    invoke-virtual {v8}, Ljava/lang/Thread;->getThreadGroup()Ljava/lang/ThreadGroup;

    move-result-object v14

    if-eqz v14, :cond_4

    .line 57
    invoke-virtual {v14}, Ljava/lang/ThreadGroup;->getName()Ljava/lang/String;

    move-result-object v14

    const-string v15, "system"

    .line 58
    invoke-virtual {v14, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_5

    goto :goto_1

    :cond_4
    move-object v14, v1

    .line 62
    :cond_5
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v15

    .line 64
    invoke-virtual {v8}, Ljava/lang/Thread;->getContextClassLoader()Ljava/lang/ClassLoader;

    move-result-object v8

    if-eqz v8, :cond_6

    .line 66
    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_3

    :cond_6
    move-object v8, v1

    :goto_3
    const-string v5, "name:%s prio:%d tid:%d \n|state:%s \n|group:%s \n|class:%s \n|classLoader:%s\n"

    move-object/from16 v16, v4

    const/4 v4, 0x7

    new-array v4, v4, [Ljava/lang/Object;

    const/16 v17, 0x0

    aput-object v9, v4, v17

    .line 69
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/4 v10, 0x1

    aput-object v9, v4, v10

    const/4 v9, 0x2

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    aput-object v11, v4, v9

    const/4 v9, 0x3

    aput-object v13, v4, v9

    const/4 v9, 0x4

    aput-object v14, v4, v9

    const/4 v9, 0x5

    aput-object v15, v4, v9

    const/4 v9, 0x6

    aput-object v8, v4, v9

    .line 68
    invoke-static {v5, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 70
    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 71
    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/StackTraceElement;

    if-eqz v4, :cond_9

    if-eqz v3, :cond_9

    const-string v5, "|stackTrace:\n "

    .line 73
    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 75
    array-length v5, v4

    const/4 v7, 0x0

    const/16 v17, 0x0

    :goto_4
    if-ge v7, v5, :cond_9

    aget-object v8, v4, v7

    if-eqz v8, :cond_7

    const-string v9, "%s\n"

    new-array v11, v10, [Ljava/lang/Object;

    .line 77
    invoke-virtual {v8}, Ljava/lang/StackTraceElement;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v12, 0x0

    aput-object v8, v11, v12

    invoke-static {v9, v11}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_5

    :cond_7
    const/4 v12, 0x0

    :goto_5
    add-int/lit8 v8, v17, 0x1

    if-lt v8, v3, :cond_8

    goto :goto_6

    :cond_8
    add-int/lit8 v7, v7, 0x1

    move/from16 v17, v8

    goto :goto_4

    :cond_9
    const/4 v12, 0x0

    :goto_6
    const-string v4, "\n"

    .line 86
    invoke-virtual {v0, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_7

    :cond_a
    move-object/from16 v16, v4

    const/4 v12, 0x0

    :goto_7
    add-int/lit8 v6, v6, 0x1

    if-lt v6, v2, :cond_b

    goto :goto_8

    :cond_b
    move-object/from16 v4, v16

    goto/16 :goto_1

    .line 95
    :cond_c
    :goto_8
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 100
    sget-object v1, Lcom/alibaba/sdk/android/man/crashreporter/a/b/b;->a:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object v0

    :catchall_0
    move-exception v0

    goto :goto_9

    :catch_0
    move-exception v0

    :try_start_2
    const-string v2, "serialization failed."

    .line 98
    invoke-static {v2, v0}, Lcom/alibaba/sdk/android/man/crashreporter/b/a;->d(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_a

    .line 100
    :goto_9
    sget-object v1, Lcom/alibaba/sdk/android/man/crashreporter/a/b/b;->a:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw v0

    :cond_d
    :goto_a
    sget-object v0, Lcom/alibaba/sdk/android/man/crashreporter/a/b/b;->a:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object v1
.end method

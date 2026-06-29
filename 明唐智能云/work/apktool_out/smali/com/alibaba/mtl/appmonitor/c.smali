.class Lcom/alibaba/mtl/appmonitor/c;
.super Ljava/lang/Object;
.source "UploadTask.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field private static f:Ljava/util/Map; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/alibaba/mtl/appmonitor/c;",
            ">;"
        }
    .end annotation
.end field

.field private static j:Z = false


# instance fields
.field private d:I

.field private e:I

.field private startTime:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>(II)V
    .locals 1

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x2bf20

    .line 26
    iput v0, p0, Lcom/alibaba/mtl/appmonitor/c;->d:I

    .line 94
    iput p1, p0, Lcom/alibaba/mtl/appmonitor/c;->e:I

    .line 95
    iput p2, p0, Lcom/alibaba/mtl/appmonitor/c;->d:I

    .line 96
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/alibaba/mtl/appmonitor/c;->startTime:J

    return-void
.end method

.method private static a(I)I
    .locals 1

    const v0, 0xfe6d

    if-eq p0, v0, :cond_0

    packed-switch p0, :pswitch_data_0

    const/4 p0, 0x0

    return p0

    :pswitch_0
    const/16 p0, 0xa

    return p0

    :pswitch_1
    const/16 p0, 0x9

    return p0

    :pswitch_2
    const/4 p0, 0x6

    return p0

    :cond_0
    const/16 p0, 0xb

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0xffdd
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static a(II)V
    .locals 10

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    .line 59
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[setStatisticsInterval] eventId"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " statisticsInterval:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "CommitTask"

    invoke-static {v2, v1}, Lcom/alibaba/mtl/log/d/i;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 60
    sget-object v1, Lcom/alibaba/mtl/appmonitor/c;->f:Ljava/util/Map;

    monitor-enter v1

    .line 61
    :try_start_0
    sget-object v2, Lcom/alibaba/mtl/appmonitor/c;->f:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/alibaba/mtl/appmonitor/c;

    if-nez v2, :cond_0

    if-lez p1, :cond_3

    .line 64
    new-instance v2, Lcom/alibaba/mtl/appmonitor/c;

    mul-int/lit16 p1, p1, 0x3e8

    invoke-direct {v2, p0, p1}, Lcom/alibaba/mtl/appmonitor/c;-><init>(II)V

    .line 65
    sget-object p1, Lcom/alibaba/mtl/appmonitor/c;->f:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {p1, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "CommitTask"

    new-array v0, v0, [Ljava/lang/Object;

    .line 66
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "post next eventId"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ": uploadTask.interval "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v2, Lcom/alibaba/mtl/appmonitor/c;->d:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v0, v3

    invoke-static {p1, v0}, Lcom/alibaba/mtl/log/d/i;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 67
    invoke-static {}, Lcom/alibaba/mtl/log/d/s;->a()Lcom/alibaba/mtl/log/d/s;

    move-result-object p1

    invoke-static {p0}, Lcom/alibaba/mtl/appmonitor/c;->a(I)I

    move-result p0

    iget v0, v2, Lcom/alibaba/mtl/appmonitor/c;->d:I

    int-to-long v3, v0

    invoke-virtual {p1, p0, v2, v3, v4}, Lcom/alibaba/mtl/log/d/s;->a(ILjava/lang/Runnable;J)V

    goto/16 :goto_0

    :cond_0
    if-lez p1, :cond_2

    .line 72
    iget v4, v2, Lcom/alibaba/mtl/appmonitor/c;->d:I

    mul-int/lit16 p1, p1, 0x3e8

    if-eq v4, p1, :cond_3

    .line 73
    invoke-static {}, Lcom/alibaba/mtl/log/d/s;->a()Lcom/alibaba/mtl/log/d/s;

    move-result-object v4

    invoke-static {p0}, Lcom/alibaba/mtl/appmonitor/c;->a(I)I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/alibaba/mtl/log/d/s;->f(I)V

    .line 74
    iput p1, v2, Lcom/alibaba/mtl/appmonitor/c;->d:I

    .line 75
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 76
    iget p1, v2, Lcom/alibaba/mtl/appmonitor/c;->d:I

    int-to-long v6, p1

    iget-wide v8, v2, Lcom/alibaba/mtl/appmonitor/c;->startTime:J

    sub-long v8, v4, v8

    sub-long/2addr v6, v8

    const-wide/16 v8, 0x0

    cmp-long p1, v6, v8

    if-gez p1, :cond_1

    move-wide v6, v8

    :cond_1
    const-string p1, "CommitTask"

    new-array v0, v0, [Ljava/lang/Object;

    .line 80
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v9, "post next eventId"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " next:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, "  uploadTask.interval: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, v2, Lcom/alibaba/mtl/appmonitor/c;->d:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    aput-object v8, v0, v3

    invoke-static {p1, v0}, Lcom/alibaba/mtl/log/d/i;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 81
    invoke-static {}, Lcom/alibaba/mtl/log/d/s;->a()Lcom/alibaba/mtl/log/d/s;

    move-result-object p1

    invoke-static {p0}, Lcom/alibaba/mtl/appmonitor/c;->a(I)I

    move-result p0

    invoke-virtual {p1, p0, v2, v6, v7}, Lcom/alibaba/mtl/log/d/s;->a(ILjava/lang/Runnable;J)V

    .line 82
    iput-wide v4, v2, Lcom/alibaba/mtl/appmonitor/c;->startTime:J

    goto :goto_0

    :cond_2
    const-string p1, "CommitTask"

    new-array v2, v0, [Ljava/lang/Object;

    .line 85
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "uploadTasks.size:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Lcom/alibaba/mtl/appmonitor/c;->f:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {p1, v2}, Lcom/alibaba/mtl/log/d/i;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 86
    sget-object p1, Lcom/alibaba/mtl/appmonitor/c;->f:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const-string p0, "CommitTask"

    new-array p1, v0, [Ljava/lang/Object;

    .line 87
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "uploadTasks.size:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/alibaba/mtl/appmonitor/c;->f:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, p1, v3

    invoke-static {p0, p1}, Lcom/alibaba/mtl/log/d/i;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 90
    :cond_3
    :goto_0
    monitor-exit v1

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method static d()V
    .locals 5

    .line 111
    invoke-static {}, Lcom/alibaba/mtl/appmonitor/a/f;->values()[Lcom/alibaba/mtl/appmonitor/a/f;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 112
    invoke-static {}, Lcom/alibaba/mtl/appmonitor/a/e;->a()Lcom/alibaba/mtl/appmonitor/a/e;

    move-result-object v4

    invoke-virtual {v3}, Lcom/alibaba/mtl/appmonitor/a/f;->a()I

    move-result v3

    invoke-virtual {v4, v3}, Lcom/alibaba/mtl/appmonitor/a/e;->a(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method static destroy()V
    .locals 6

    .line 51
    invoke-static {}, Lcom/alibaba/mtl/appmonitor/a/f;->values()[Lcom/alibaba/mtl/appmonitor/a/f;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v4, v0, v3

    .line 52
    invoke-static {}, Lcom/alibaba/mtl/log/d/s;->a()Lcom/alibaba/mtl/log/d/s;

    move-result-object v5

    invoke-virtual {v4}, Lcom/alibaba/mtl/appmonitor/a/f;->a()I

    move-result v4

    invoke-static {v4}, Lcom/alibaba/mtl/appmonitor/c;->a(I)I

    move-result v4

    invoke-virtual {v5, v4}, Lcom/alibaba/mtl/log/d/s;->f(I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 54
    :cond_0
    sput-boolean v2, Lcom/alibaba/mtl/appmonitor/c;->j:Z

    const/4 v0, 0x0

    .line 55
    sput-object v0, Lcom/alibaba/mtl/appmonitor/c;->f:Ljava/util/Map;

    return-void
.end method

.method static init()V
    .locals 9

    .line 33
    sget-boolean v0, Lcom/alibaba/mtl/appmonitor/c;->j:Z

    if-nez v0, :cond_2

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "init StatisticsAlarmEvent"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "CommitTask"

    .line 34
    invoke-static {v2, v1}, Lcom/alibaba/mtl/log/d/i;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 35
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v1, Lcom/alibaba/mtl/appmonitor/c;->f:Ljava/util/Map;

    .line 36
    invoke-static {}, Lcom/alibaba/mtl/appmonitor/a/f;->values()[Lcom/alibaba/mtl/appmonitor/a/f;

    move-result-object v1

    .line 37
    array-length v2, v1

    :goto_0
    if-ge v3, v2, :cond_1

    aget-object v4, v1, v3

    .line 38
    invoke-virtual {v4}, Lcom/alibaba/mtl/appmonitor/a/f;->isOpen()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 39
    invoke-virtual {v4}, Lcom/alibaba/mtl/appmonitor/a/f;->a()I

    move-result v5

    .line 40
    invoke-virtual {v4}, Lcom/alibaba/mtl/appmonitor/a/f;->c()I

    move-result v4

    .line 41
    new-instance v6, Lcom/alibaba/mtl/appmonitor/c;

    mul-int/lit16 v4, v4, 0x3e8

    invoke-direct {v6, v5, v4}, Lcom/alibaba/mtl/appmonitor/c;-><init>(II)V

    .line 42
    sget-object v4, Lcom/alibaba/mtl/appmonitor/c;->f:Ljava/util/Map;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v4, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    invoke-static {}, Lcom/alibaba/mtl/log/d/s;->a()Lcom/alibaba/mtl/log/d/s;

    move-result-object v4

    invoke-static {v5}, Lcom/alibaba/mtl/appmonitor/c;->a(I)I

    move-result v5

    iget v7, v6, Lcom/alibaba/mtl/appmonitor/c;->d:I

    int-to-long v7, v7

    invoke-virtual {v4, v5, v6, v7, v8}, Lcom/alibaba/mtl/log/d/s;->a(ILjava/lang/Runnable;J)V

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 46
    :cond_1
    sput-boolean v0, Lcom/alibaba/mtl/appmonitor/c;->j:Z

    :cond_2
    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "check&commit event:"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 101
    iget v1, p0, Lcom/alibaba/mtl/appmonitor/c;->e:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const-string v1, "CommitTask"

    invoke-static {v1, v0}, Lcom/alibaba/mtl/log/d/i;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 102
    invoke-static {}, Lcom/alibaba/mtl/appmonitor/a/e;->a()Lcom/alibaba/mtl/appmonitor/a/e;

    move-result-object v0

    iget v4, p0, Lcom/alibaba/mtl/appmonitor/c;->e:I

    invoke-virtual {v0, v4}, Lcom/alibaba/mtl/appmonitor/a/e;->a(I)V

    .line 103
    sget-object v0, Lcom/alibaba/mtl/appmonitor/c;->f:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsValue(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 104
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/alibaba/mtl/appmonitor/c;->startTime:J

    new-array v0, v3, [Ljava/lang/Object;

    .line 105
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "next:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/alibaba/mtl/appmonitor/c;->e:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v2

    invoke-static {v1, v0}, Lcom/alibaba/mtl/log/d/i;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 106
    invoke-static {}, Lcom/alibaba/mtl/log/d/s;->a()Lcom/alibaba/mtl/log/d/s;

    move-result-object v0

    iget v1, p0, Lcom/alibaba/mtl/appmonitor/c;->e:I

    invoke-static {v1}, Lcom/alibaba/mtl/appmonitor/c;->a(I)I

    move-result v1

    iget v2, p0, Lcom/alibaba/mtl/appmonitor/c;->d:I

    int-to-long v2, v2

    invoke-virtual {v0, v1, p0, v2, v3}, Lcom/alibaba/mtl/log/d/s;->a(ILjava/lang/Runnable;J)V

    :cond_0
    return-void
.end method

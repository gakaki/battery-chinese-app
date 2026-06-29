.class public Lcom/ali/telescope/util/a/a;
.super Ljava/lang/Object;
.source "CpuTracker.java"


# static fields
.field static a:Ljava/lang/reflect/Method;

.field static aP:I

.field static ag:J

.field static ah:J

.field static ai:J

.field public static aj:J

.field static ak:J

.field static al:J

.field static am:J

.field static an:J

.field static ao:J

.field static ap:J

.field public static volatile b:Lcom/ali/telescope/internal/plugins/c/c;

.field static final c:[I

.field static final d:[I

.field static r:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    const/16 v0, 0x8

    new-array v0, v0, [I

    .line 28
    fill-array-data v0, :array_0

    sput-object v0, Lcom/ali/telescope/util/a/a;->c:[I

    const/16 v0, 0x17

    new-array v1, v0, [I

    .line 40
    fill-array-data v1, :array_1

    sput-object v1, Lcom/ali/telescope/util/a/a;->d:[I

    const-wide/16 v1, 0x0

    .line 76
    sput-wide v1, Lcom/ali/telescope/util/a/a;->aj:J

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 93
    :try_start_0
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v3

    .line 94
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "/proc/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "/stat"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcom/ali/telescope/util/a/a;->r:Ljava/lang/String;

    .line 95
    const-class v3, Landroid/os/Process;

    const-string v4, "readProcFile"

    const/4 v5, 0x5

    new-array v5, v5, [Ljava/lang/Class;

    const-class v6, Ljava/lang/String;

    aput-object v6, v5, v1

    const-class v6, [I

    aput-object v6, v5, v2

    const/4 v6, 0x2

    const-class v7, [Ljava/lang/String;

    aput-object v7, v5, v6

    const/4 v6, 0x3

    const-class v7, [J

    aput-object v7, v5, v6

    const/4 v6, 0x4

    const-class v7, [F

    aput-object v7, v5, v6

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    sput-object v3, Lcom/ali/telescope/util/a/a;->a:Ljava/lang/reflect/Method;

    .line 96
    invoke-virtual {v3, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v3

    .line 99
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    const/16 v3, 0xa

    .line 102
    :try_start_1
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v4

    invoke-virtual {v4}, Lcom/ali/telescope/data/DeviceInfoManager;->getApiLevel()I

    move-result v4

    if-lt v4, v0, :cond_0

    sget v0, Lcom/ali/telescope/util/a/a;->aP:I

    if-nez v0, :cond_0

    const-string v0, "libcore.io.Libcore"

    .line 103
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v4, "libcore.io.Os"

    .line 104
    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const-string v5, "os"

    .line 105
    invoke-virtual {v0, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v5

    .line 106
    invoke-virtual {v5, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 107
    invoke-virtual {v5, v0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v5, "sysconf"

    new-array v6, v2, [Ljava/lang/Class;

    .line 108
    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v7, v6, v1

    invoke-virtual {v4, v5, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 109
    invoke-virtual {v4, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v2, v2, [Ljava/lang/Object;

    .line 110
    sget v5, Landroid/system/OsConstants;->_SC_CLK_TCK:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v2, v1

    invoke-virtual {v4, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v4, 0x3e8

    .line 111
    div-long/2addr v4, v0

    long-to-int v0, v4

    sput v0, Lcom/ali/telescope/util/a/a;->aP:I

    goto :goto_1

    .line 113
    :cond_0
    sput v3, Lcom/ali/telescope/util/a/a;->aP:I

    .line 115
    :goto_1
    sget v0, Lcom/ali/telescope/util/a/a;->aP:I

    if-nez v0, :cond_1

    .line 116
    sput v3, Lcom/ali/telescope/util/a/a;->aP:I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    :catch_1
    move-exception v0

    .line 119
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 120
    sput v3, Lcom/ali/telescope/util/a/a;->aP:I

    :cond_1
    :goto_2
    return-void

    nop

    :array_0
    .array-data 4
        0x120
        0x2020
        0x2020
        0x2020
        0x2020
        0x2020
        0x2020
        0x2020
    .end array-data

    :array_1
    .array-data 4
        0x20
        0x220
        0x20
        0x20
        0x20
        0x20
        0x20
        0x20
        0x20
        0x2020
        0x20
        0x2020
        0x20
        0x2020
        0x2020
        0x20
        0x20
        0x20
        0x20
        0x2020
        0x20
        0x2020
        0x20
    .end array-data
.end method

.method public static declared-synchronized a()Lcom/ali/telescope/internal/plugins/c/c;
    .locals 30

    const-class v1, Lcom/ali/telescope/util/a/a;

    monitor-enter v1

    .line 130
    :try_start_0
    new-instance v2, Lcom/ali/telescope/internal/plugins/c/c;

    invoke-direct {v2}, Lcom/ali/telescope/internal/plugins/c/c;-><init>()V

    .line 131
    invoke-static {}, Lcom/ali/telescope/util/m;->getTime()J

    move-result-wide v3

    iput-wide v3, v2, Lcom/ali/telescope/internal/plugins/c/c;->a:J

    .line 133
    sget-object v0, Lcom/ali/telescope/util/a/a;->a:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_7

    sget-object v0, Lcom/ali/telescope/util/a/a;->r:Ljava/lang/String;

    if-nez v0, :cond_0

    goto/16 :goto_2

    :cond_0
    const/4 v0, 0x7

    new-array v0, v0, [J

    const/4 v3, 0x6

    new-array v4, v3, [J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 143
    :try_start_1
    sget-object v5, Lcom/ali/telescope/util/a/a;->a:Ljava/lang/reflect/Method;

    const/4 v6, 0x5

    new-array v7, v6, [Ljava/lang/Object;

    const-string v8, "/proc/stat"

    const/4 v9, 0x0

    aput-object v8, v7, v9

    sget-object v8, Lcom/ali/telescope/util/a/a;->c:[I

    const/4 v10, 0x1

    aput-object v8, v7, v10

    const/4 v8, 0x2

    const/4 v11, 0x0

    aput-object v11, v7, v8

    const/4 v12, 0x3

    aput-object v0, v7, v12

    const/4 v13, 0x4

    aput-object v11, v7, v13

    invoke-virtual {v5, v11, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 145
    sget-object v5, Lcom/ali/telescope/util/a/a;->a:Ljava/lang/reflect/Method;

    new-array v7, v6, [Ljava/lang/Object;

    sget-object v14, Lcom/ali/telescope/util/a/a;->r:Ljava/lang/String;

    aput-object v14, v7, v9

    sget-object v14, Lcom/ali/telescope/util/a/a;->d:[I

    aput-object v14, v7, v10

    aput-object v11, v7, v8

    aput-object v4, v7, v12

    aput-object v11, v7, v13

    invoke-virtual {v5, v11, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_1
    if-eqz v5, :cond_6

    .line 167
    :try_start_2
    aget-wide v14, v4, v8

    .line 168
    aget-wide v16, v4, v12

    .line 169
    aget-wide v18, v4, v13

    sput-wide v18, Lcom/ali/telescope/util/a/a;->ai:J

    .line 170
    aget-wide v18, v4, v6

    sget v4, Lcom/ali/telescope/util/a/a;->aP:I

    int-to-long v4, v4

    mul-long v18, v18, v4

    sput-wide v18, Lcom/ali/telescope/util/a/a;->aj:J

    .line 172
    sget-wide v4, Lcom/ali/telescope/util/a/a;->ag:J

    cmp-long v7, v14, v4

    if-ltz v7, :cond_2

    sget-wide v4, Lcom/ali/telescope/util/a/a;->ah:J

    cmp-long v7, v16, v4

    if-ltz v7, :cond_2

    .line 173
    sget-wide v4, Lcom/ali/telescope/util/a/a;->ag:J

    sub-long v4, v14, v4

    long-to-int v5, v4

    .line 174
    sget-wide v18, Lcom/ali/telescope/util/a/a;->ah:J

    sub-long v3, v16, v18

    long-to-int v4, v3

    goto :goto_0

    :cond_2
    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 182
    :goto_0
    aget-wide v18, v0, v9

    aget-wide v10, v0, v10

    add-long v18, v18, v10

    .line 184
    aget-wide v10, v0, v8

    .line 186
    aget-wide v20, v0, v12

    .line 188
    aget-wide v12, v0, v13

    .line 189
    aget-wide v22, v0, v6

    const/4 v3, 0x6

    .line 190
    aget-wide v6, v0, v3

    .line 192
    sget-wide v24, Lcom/ali/telescope/util/a/a;->ak:J

    cmp-long v0, v18, v24

    if-ltz v0, :cond_4

    sget-wide v24, Lcom/ali/telescope/util/a/a;->al:J

    cmp-long v0, v10, v24

    if-ltz v0, :cond_4

    sget-wide v24, Lcom/ali/telescope/util/a/a;->am:J

    cmp-long v0, v12, v24

    if-ltz v0, :cond_4

    sget-wide v24, Lcom/ali/telescope/util/a/a;->an:J

    cmp-long v0, v22, v24

    if-ltz v0, :cond_4

    sget-wide v24, Lcom/ali/telescope/util/a/a;->ao:J

    cmp-long v0, v6, v24

    if-ltz v0, :cond_4

    sget-wide v24, Lcom/ali/telescope/util/a/a;->ap:J

    cmp-long v0, v20, v24

    if-ltz v0, :cond_4

    .line 195
    sget-wide v8, Lcom/ali/telescope/util/a/a;->ak:J

    sub-long v8, v18, v8

    long-to-int v0, v8

    .line 196
    sget-wide v8, Lcom/ali/telescope/util/a/a;->al:J

    sub-long v8, v10, v8

    long-to-int v3, v8

    .line 197
    sget-wide v8, Lcom/ali/telescope/util/a/a;->am:J

    sub-long v8, v12, v8

    long-to-int v9, v8

    .line 198
    sget-wide v24, Lcom/ali/telescope/util/a/a;->an:J

    move-wide/from16 v26, v12

    sub-long v12, v22, v24

    long-to-int v8, v12

    .line 199
    sget-wide v12, Lcom/ali/telescope/util/a/a;->ao:J

    sub-long v12, v6, v12

    long-to-int v13, v12

    .line 200
    sget-wide v24, Lcom/ali/telescope/util/a/a;->ap:J

    move-wide/from16 v28, v6

    sub-long v6, v20, v24

    long-to-int v7, v6

    add-int/2addr v0, v3

    add-int/2addr v9, v0

    add-int/2addr v9, v8

    add-int/2addr v9, v13

    add-int/2addr v9, v7

    int-to-long v6, v9

    const-wide/16 v8, 0x1

    cmp-long v3, v6, v8

    if-lez v3, :cond_5

    add-int/2addr v5, v4

    const/16 v3, 0x64

    mul-int/lit8 v5, v5, 0x64

    int-to-long v4, v5

    .line 207
    div-long/2addr v4, v6

    long-to-int v5, v4

    int-to-short v4, v5

    iput-short v4, v2, Lcom/ali/telescope/internal/plugins/c/c;->a:S

    mul-int/lit8 v0, v0, 0x64

    int-to-long v4, v0

    .line 208
    div-long/2addr v4, v6

    long-to-int v0, v4

    int-to-short v0, v0

    iput-short v0, v2, Lcom/ali/telescope/internal/plugins/c/c;->b:S

    .line 209
    iget-short v0, v2, Lcom/ali/telescope/internal/plugins/c/c;->b:S

    if-le v0, v3, :cond_3

    .line 210
    iput-short v3, v2, Lcom/ali/telescope/internal/plugins/c/c;->b:S

    .line 212
    :cond_3
    iget-short v0, v2, Lcom/ali/telescope/internal/plugins/c/c;->a:S

    iget-short v3, v2, Lcom/ali/telescope/internal/plugins/c/c;->b:S

    if-le v0, v3, :cond_5

    .line 213
    iget-short v0, v2, Lcom/ali/telescope/internal/plugins/c/c;->b:S

    iput-short v0, v2, Lcom/ali/telescope/internal/plugins/c/c;->a:S

    goto :goto_1

    :cond_4
    move-wide/from16 v28, v6

    move-wide/from16 v26, v12

    .line 217
    iput-short v9, v2, Lcom/ali/telescope/internal/plugins/c/c;->a:S

    .line 218
    iput-short v9, v2, Lcom/ali/telescope/internal/plugins/c/c;->b:S

    .line 220
    :cond_5
    :goto_1
    sput-wide v14, Lcom/ali/telescope/util/a/a;->ag:J

    .line 221
    sput-wide v16, Lcom/ali/telescope/util/a/a;->ah:J

    .line 222
    sput-wide v18, Lcom/ali/telescope/util/a/a;->ak:J

    .line 223
    sput-wide v10, Lcom/ali/telescope/util/a/a;->al:J

    .line 224
    sput-wide v26, Lcom/ali/telescope/util/a/a;->am:J

    .line 225
    sput-wide v22, Lcom/ali/telescope/util/a/a;->an:J

    .line 226
    sput-wide v28, Lcom/ali/telescope/util/a/a;->ao:J

    .line 227
    sput-wide v20, Lcom/ali/telescope/util/a/a;->ap:J

    .line 229
    :cond_6
    sput-object v2, Lcom/ali/telescope/util/a/a;->b:Lcom/ali/telescope/internal/plugins/c/c;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 230
    monitor-exit v1

    return-object v2

    :catch_0
    move-exception v0

    .line 148
    :try_start_3
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 149
    sput-object v2, Lcom/ali/telescope/util/a/a;->b:Lcom/ali/telescope/internal/plugins/c/c;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 150
    monitor-exit v1

    return-object v2

    :cond_7
    :goto_2
    :try_start_4
    const-string v0, "CpuTracker"

    .line 134
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "readProcFile : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Lcom/ali/telescope/util/a/a;->a:Ljava/lang/reflect/Method;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", mPidStatFile : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Lcom/ali/telescope/util/a/a;->r:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    sput-object v2, Lcom/ali/telescope/util/a/a;->b:Lcom/ali/telescope/internal/plugins/c/c;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 136
    monitor-exit v1

    return-object v2

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public static declared-synchronized b()Lcom/ali/telescope/internal/plugins/c/c;
    .locals 2

    const-class v0, Lcom/ali/telescope/util/a/a;

    monitor-enter v0

    .line 234
    :try_start_0
    sget-object v1, Lcom/ali/telescope/util/a/a;->b:Lcom/ali/telescope/internal/plugins/c/c;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

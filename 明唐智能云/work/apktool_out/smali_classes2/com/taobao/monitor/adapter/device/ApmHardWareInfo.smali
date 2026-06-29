.class public Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;
.super Ljava/lang/Object;
.source "ApmHardWareInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/taobao/monitor/adapter/device/ApmHardWareInfo$a;,
        Lcom/taobao/monitor/adapter/device/ApmHardWareInfo$b;
    }
.end annotation


# instance fields
.field private final a:Landroid/content/SharedPreferences$Editor;

.field a:Landroid/view/ViewGroup;

.field a:Lcom/taobao/monitor/adapter/device/ApmHardWareInfo$a;

.field private final a:Lcom/taobao/monitor/adapter/device/a;

.field d:J

.field e:Ljava/lang/String;

.field f:Ljava/lang/String;


# direct methods
.method static synthetic a(Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;)Landroid/content/SharedPreferences$Editor;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;->a:Landroid/content/SharedPreferences$Editor;

    return-object p0
.end method

.method static synthetic a(Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;)Lcom/taobao/monitor/adapter/device/a;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;->a:Lcom/taobao/monitor/adapter/device/a;

    return-object p0
.end method


# virtual methods
.method a()J
    .locals 11

    const-wide/16 v0, 0x0

    .line 196
    :try_start_0
    new-instance v2, Ljava/io/File;

    const-string v3, "/sys/devices/platform/gpusysfs/gpu_max_clock"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 197
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_0

    .line 198
    new-instance v2, Ljava/io/File;

    const-string v3, "/sys/devices/platform/gpusysfs/max_freq"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 200
    :cond_0
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    const-wide/16 v4, 0x3e8

    if-eqz v3, :cond_3

    .line 201
    new-instance v3, Ljava/io/FileReader;

    invoke-direct {v3, v2}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    .line 202
    new-instance v2, Ljava/io/BufferedReader;

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 203
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 205
    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    cmp-long v2, v6, v0

    if-lez v2, :cond_2

    .line 207
    :try_start_1
    div-long v8, v6, v4

    div-long v6, v8, v4

    goto :goto_0

    :cond_1
    move-wide v6, v0

    .line 210
    :cond_2
    :goto_0
    invoke-virtual {v3}, Ljava/io/FileReader;->close()V

    cmp-long v2, v6, v0

    if-lez v2, :cond_4

    return-wide v6

    :cond_3
    move-wide v6, v0

    .line 217
    :cond_4
    new-instance v2, Ljava/io/File;

    const-string v3, "/sys/class/devfreq/"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 218
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_9

    .line 219
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    if-nez v2, :cond_5

    return-wide v0

    :cond_5
    const/4 v3, 0x0

    .line 223
    :goto_1
    array-length v8, v2

    if-ge v3, v8, :cond_9

    .line 224
    aget-object v8, v2, v3

    .line 225
    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "kgsl"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_8

    .line 226
    new-instance v8, Ljava/io/File;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v10, v2, v3

    invoke-virtual {v10}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "/max_freq"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 227
    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v9

    if-nez v9, :cond_6

    .line 228
    new-instance v8, Ljava/io/File;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v2, v2, v3

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/max_gpuclk"

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v8, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 230
    :cond_6
    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_9

    .line 231
    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, v8}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    .line 232
    new-instance v3, Ljava/io/BufferedReader;

    invoke-direct {v3, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 233
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_7

    .line 235
    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    cmp-long v3, v6, v0

    if-lez v3, :cond_7

    .line 237
    div-long v8, v6, v4

    div-long/2addr v8, v4

    move-wide v6, v8

    .line 240
    :cond_7
    invoke-virtual {v2}, Ljava/io/FileReader;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :cond_8
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :catch_0
    nop

    goto :goto_2

    :catch_1
    move-wide v6, v0

    :cond_9
    :goto_2
    cmp-long v2, v6, v0

    if-nez v2, :cond_a

    const-string v0, "/sys/devices/"

    .line 251
    invoke-virtual {p0, v0}, Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;->a(Ljava/lang/String;)J

    move-result-wide v6

    :cond_a
    return-wide v6
.end method

.method a(Ljava/lang/String;)J
    .locals 9

    const-wide/16 v0, 0x0

    .line 265
    :try_start_0
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 267
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 268
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    if-nez v2, :cond_0

    return-wide v0

    :cond_0
    const/4 v3, 0x0

    move-wide v4, v0

    .line 272
    :goto_0
    :try_start_1
    array-length v6, v2

    if-ge v3, v6, :cond_3

    .line 273
    aget-object v6, v2, v3

    if-eqz v6, :cond_1

    .line 274
    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "kgsl"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-virtual {v6}, Ljava/io/File;->isDirectory()Z

    move-result v7

    if-eqz v7, :cond_1

    .line 275
    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;->a(Ljava/lang/String;)J

    move-result-wide v4

    cmp-long v6, v4, v0

    if-lez v6, :cond_1

    return-wide v4

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    move-wide v4, v0

    .line 282
    :cond_3
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "/max_freq"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 283
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_4

    .line 284
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/max_gpuclk"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 286
    :cond_4
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 287
    new-instance p1, Ljava/io/FileReader;

    invoke-direct {p1, v2}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    .line 288
    new-instance v2, Ljava/io/BufferedReader;

    invoke-direct {v2, p1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 289
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_6

    .line 291
    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    cmp-long v4, v2, v0

    if-lez v4, :cond_5

    const-wide/16 v0, 0x3e8

    .line 293
    :try_start_2
    div-long v4, v2, v0

    div-long/2addr v4, v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catch_0
    move-wide v0, v2

    goto :goto_3

    :cond_5
    move-wide v0, v2

    goto :goto_2

    :cond_6
    :goto_1
    move-wide v0, v4

    .line 296
    :goto_2
    :try_start_3
    invoke-virtual {p1}, Ljava/io/FileReader;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_3

    :catch_1
    move-wide v0, v4

    :catch_2
    :goto_3
    move-wide v4, v0

    :cond_7
    return-wide v4
.end method

.method public getGpuInfo(Landroid/app/Activity;)V
    .locals 2

    .line 59
    :try_start_0
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;->a:Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    .line 61
    new-instance v0, Lcom/taobao/monitor/adapter/device/ApmHardWareInfo$a;

    invoke-direct {v0, p0, p1}, Lcom/taobao/monitor/adapter/device/ApmHardWareInfo$a;-><init>(Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;->a:Lcom/taobao/monitor/adapter/device/ApmHardWareInfo$a;

    const/4 p1, 0x0

    .line 62
    invoke-virtual {v0, p1}, Lcom/taobao/monitor/adapter/device/ApmHardWareInfo$a;->setAlpha(F)V

    .line 63
    new-instance p1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v0, 0x1

    invoke-direct {p1, v0, v0}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 64
    iget-object v0, p0, Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;->a:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/taobao/monitor/adapter/device/ApmHardWareInfo;->a:Lcom/taobao/monitor/adapter/device/ApmHardWareInfo$a;

    invoke-virtual {v0, v1, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 67
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

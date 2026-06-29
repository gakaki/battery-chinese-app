.class public Lcom/ali/telescope/data/DeviceInfoManager;
.super Ljava/lang/Object;
.source "DeviceInfoManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ali/telescope/data/DeviceInfoManager$TeleRenderer;,
        Lcom/ali/telescope/data/DeviceInfoManager$TeleGLSurfaceView;,
        Lcom/ali/telescope/data/DeviceInfoManager$InstanceHolder;
    }
.end annotation


# static fields
.field static final TAG:Ljava/lang/String; = "DeviceInfoManager"


# instance fields
.field apiLevel:Ljava/lang/Integer;

.field cpuArch:Ljava/lang/String;

.field cpuBrand:Ljava/lang/String;

.field cpuFreqArray:[F

.field cpuMaxFreq:Ljava/lang/Float;

.field cpuMinFreq:Ljava/lang/Float;

.field cpuModel:Ljava/lang/String;

.field cpuProcessCount:Ljava/lang/Integer;

.field deviceTotalMemory:Ljava/lang/Long;

.field gpuMaxFreq:Ljava/lang/Long;

.field isEmulator:Ljava/lang/Boolean;

.field isRooted:Ljava/lang/Boolean;

.field volatile mApplicationContext:Landroid/content/Context;

.field volatile mContext:Landroid/content/Context;

.field mGpuInfoFilePath:Ljava/lang/String;

.field mIsGpuFileExist:Z

.field mTeleGLSurfaceView:Lcom/ali/telescope/data/DeviceInfoManager$TeleGLSurfaceView;

.field mViewGroup:Landroid/view/ViewGroup;

.field memoryThreshold:Ljava/lang/Integer;

.field public mobileBrand:Ljava/lang/String;

.field public mobileModel:Ljava/lang/String;

.field screenDensity:Ljava/lang/Float;

.field screenHeight:Ljava/lang/Integer;

.field screenWidth:Ljava/lang/Integer;

.field storeTotalSize:Ljava/lang/Integer;


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 40
    iput-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->isRooted:Ljava/lang/Boolean;

    .line 44
    iput-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->isEmulator:Ljava/lang/Boolean;

    const-wide/16 v1, 0x0

    .line 49
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iput-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->deviceTotalMemory:Ljava/lang/Long;

    const/4 v2, 0x0

    .line 57
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iput-object v2, p0, Lcom/ali/telescope/data/DeviceInfoManager;->memoryThreshold:Ljava/lang/Integer;

    .line 62
    iput-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuModel:Ljava/lang/String;

    .line 66
    iput-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuBrand:Ljava/lang/String;

    .line 70
    iput-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuArch:Ljava/lang/String;

    .line 74
    iput-object v2, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuProcessCount:Ljava/lang/Integer;

    const/4 v3, 0x0

    .line 78
    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    iput-object v3, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuMaxFreq:Ljava/lang/Float;

    .line 82
    iput-object v3, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuMinFreq:Ljava/lang/Float;

    .line 86
    iput-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuFreqArray:[F

    .line 99
    iput-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->gpuMaxFreq:Ljava/lang/Long;

    .line 104
    iput-object v2, p0, Lcom/ali/telescope/data/DeviceInfoManager;->screenWidth:Ljava/lang/Integer;

    .line 108
    iput-object v2, p0, Lcom/ali/telescope/data/DeviceInfoManager;->screenHeight:Ljava/lang/Integer;

    .line 112
    iput-object v3, p0, Lcom/ali/telescope/data/DeviceInfoManager;->screenDensity:Ljava/lang/Float;

    .line 117
    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    iput-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->mobileModel:Ljava/lang/String;

    .line 121
    sget-object v1, Landroid/os/Build;->BRAND:Ljava/lang/String;

    iput-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->mobileBrand:Ljava/lang/String;

    .line 126
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->apiLevel:Ljava/lang/Integer;

    .line 130
    iput-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->storeTotalSize:Ljava/lang/Integer;

    return-void
.end method

.method private getSystemPropertyFromShell(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    const-string v0, ""

    if-eqz p1, :cond_2

    .line 890
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 893
    :cond_0
    :try_start_0
    new-instance v1, Ljava/lang/ProcessBuilder;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "/system/bin/getprop"

    aput-object v4, v2, v3

    const/4 v3, 0x1

    aput-object p1, v2, v3

    invoke-direct {v1, v2}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 894
    invoke-virtual {v1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v2, 0x0

    .line 898
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    .line 899
    new-instance v4, Ljava/io/InputStreamReader;

    invoke-direct {v4, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 900
    new-instance v3, Ljava/io/BufferedReader;

    invoke-direct {v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 902
    :try_start_2
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 903
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 905
    :cond_1
    :try_start_3
    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V

    .line 906
    invoke-static {v3}, Lcom/ali/telescope/util/d;->closeQuietly(Ljava/io/Closeable;)V

    goto :goto_1

    :catchall_0
    move-exception v2

    goto :goto_0

    :catchall_1
    move-exception v3

    move-object v5, v3

    move-object v3, v2

    move-object v2, v5

    .line 905
    :goto_0
    invoke-virtual {v1}, Ljava/lang/Process;->destroy()V

    .line 906
    invoke-static {v3}, Lcom/ali/telescope/util/d;->closeQuietly(Ljava/io/Closeable;)V

    throw v2
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    .line 909
    :catch_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Couldn\'t find the property value for \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\'"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "DeviceInfoManager"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_1
    return-object v0
.end method

.method static getTotalMemFromFile()I
    .locals 4

    const-string v0, ""

    const/16 v1, 0x400

    .line 615
    :try_start_0
    new-instance v2, Ljava/io/FileReader;

    const-string v3, "/proc/meminfo"

    invoke-direct {v2, v3}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    .line 616
    new-instance v3, Ljava/io/BufferedReader;

    invoke-direct {v3, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 618
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    .line 619
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V

    if-eqz v2, :cond_0

    const-string v3, "MemTotal:"

    .line 621
    invoke-virtual {v2, v3, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "kB"

    .line 622
    invoke-virtual {v2, v3, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const-string v3, " "

    .line 623
    invoke-virtual {v2, v3, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 624
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 626
    :goto_0
    div-int/lit16 v1, v0, 0x400
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return v1
.end method

.method private initGpuAndCpuInfo()V
    .locals 2

    .line 168
    invoke-virtual {p0}, Lcom/ali/telescope/data/DeviceInfoManager;->readCpuAndGpuInfo()V

    .line 170
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuArch:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 171
    invoke-virtual {p0}, Lcom/ali/telescope/data/DeviceInfoManager;->initCpuArch()V

    .line 173
    :cond_0
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuModel:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuBrand:Ljava/lang/String;

    if-nez v0, :cond_2

    .line 174
    :cond_1
    invoke-virtual {p0}, Lcom/ali/telescope/data/DeviceInfoManager;->initCpuBranchAndModel()V

    .line 176
    :cond_2
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuProcessCount:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-nez v0, :cond_3

    .line 177
    invoke-virtual {p0}, Lcom/ali/telescope/data/DeviceInfoManager;->initCpuProcessCount()V

    .line 179
    :cond_3
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuFreqArray:[F

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuMaxFreq:Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuMinFreq:Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_5

    .line 180
    :cond_4
    invoke-virtual {p0}, Lcom/ali/telescope/data/DeviceInfoManager;->initCpuFreq()V

    .line 182
    :cond_5
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->gpuMaxFreq:Ljava/lang/Long;

    if-nez v0, :cond_6

    .line 183
    invoke-virtual {p0}, Lcom/ali/telescope/data/DeviceInfoManager;->initGpuMaxFreq()V

    :cond_6
    return-void
.end method

.method public static instance()Lcom/ali/telescope/data/DeviceInfoManager;
    .locals 1

    .line 149
    sget-object v0, Lcom/ali/telescope/data/DeviceInfoManager$InstanceHolder;->INSTANCE:Lcom/ali/telescope/data/DeviceInfoManager;

    return-object v0
.end method


# virtual methods
.method destroy()V
    .locals 1

    const/4 v0, 0x0

    .line 754
    iput-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->mTeleGLSurfaceView:Lcom/ali/telescope/data/DeviceInfoManager$TeleGLSurfaceView;

    .line 755
    iput-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->mViewGroup:Landroid/view/ViewGroup;

    return-void
.end method

.method public getApiLevel()I
    .locals 1

    .line 322
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->apiLevel:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getCpuArch()Ljava/lang/String;
    .locals 1

    .line 243
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuArch:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 244
    invoke-virtual {p0}, Lcom/ali/telescope/data/DeviceInfoManager;->initCpuArch()V

    .line 246
    :cond_0
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuArch:Ljava/lang/String;

    return-object v0
.end method

.method public getCpuBrand()Ljava/lang/String;
    .locals 1

    .line 229
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuBrand:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 230
    invoke-virtual {p0}, Lcom/ali/telescope/data/DeviceInfoManager;->initCpuBranchAndModel()V

    .line 232
    :cond_0
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuBrand:Ljava/lang/String;

    return-object v0
.end method

.method public getCpuFreqArray()[F
    .locals 1

    .line 271
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuFreqArray:[F

    if-eqz v0, :cond_0

    array-length v0, v0

    if-nez v0, :cond_1

    .line 272
    :cond_0
    invoke-virtual {p0}, Lcom/ali/telescope/data/DeviceInfoManager;->initCpuFreq()V

    .line 274
    :cond_1
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuFreqArray:[F

    return-object v0
.end method

.method public getCpuMaxFreq()F
    .locals 2

    .line 257
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuMaxFreq:Ljava/lang/Float;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_1

    .line 258
    :cond_0
    invoke-virtual {p0}, Lcom/ali/telescope/data/DeviceInfoManager;->initCpuFreq()V

    .line 260
    :cond_1
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuMaxFreq:Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    return v0
.end method

.method public getCpuMinFreq()F
    .locals 2

    .line 264
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuMinFreq:Ljava/lang/Float;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_1

    .line 265
    :cond_0
    invoke-virtual {p0}, Lcom/ali/telescope/data/DeviceInfoManager;->initCpuFreq()V

    .line 267
    :cond_1
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuMinFreq:Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    return v0
.end method

.method public getCpuModel()Ljava/lang/String;
    .locals 1

    .line 236
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuModel:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 237
    invoke-virtual {p0}, Lcom/ali/telescope/data/DeviceInfoManager;->initCpuBranchAndModel()V

    .line 239
    :cond_0
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuModel:Ljava/lang/String;

    return-object v0
.end method

.method public getCpuProcessCount()I
    .locals 1

    .line 250
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuProcessCount:Ljava/lang/Integer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-gtz v0, :cond_1

    .line 251
    :cond_0
    invoke-virtual {p0}, Lcom/ali/telescope/data/DeviceInfoManager;->initCpuProcessCount()V

    .line 253
    :cond_1
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuProcessCount:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getDeviceTotalMemory()J
    .locals 5

    .line 215
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->deviceTotalMemory:Ljava/lang/Long;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_1

    .line 216
    :cond_0
    invoke-virtual {p0}, Lcom/ali/telescope/data/DeviceInfoManager;->initMemeryInfo()V

    .line 218
    :cond_1
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->deviceTotalMemory:Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method getGpuFreq()J
    .locals 11

    const-wide/16 v0, 0x0

    .line 640
    :try_start_0
    new-instance v2, Ljava/io/File;

    const-string v3, "/sys/devices/platform/gpusysfs/gpu_max_clock"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 641
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_0

    .line 642
    new-instance v2, Ljava/io/File;

    const-string v3, "/sys/devices/platform/gpusysfs/max_freq"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 644
    :cond_0
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    const-wide/16 v4, 0x3e8

    if-eqz v3, :cond_3

    .line 645
    new-instance v3, Ljava/io/FileReader;

    invoke-direct {v3, v2}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    .line 646
    new-instance v2, Ljava/io/BufferedReader;

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 647
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 649
    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    cmp-long v2, v6, v0

    if-lez v2, :cond_2

    .line 651
    :try_start_1
    div-long v8, v6, v4

    div-long v6, v8, v4

    goto :goto_0

    :cond_1
    move-wide v6, v0

    .line 654
    :cond_2
    :goto_0
    invoke-virtual {v3}, Ljava/io/FileReader;->close()V

    cmp-long v2, v6, v0

    if-lez v2, :cond_4

    return-wide v6

    :cond_3
    move-wide v6, v0

    .line 661
    :cond_4
    new-instance v2, Ljava/io/File;

    const-string v3, "/sys/class/devfreq/"

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 662
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_9

    .line 663
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2

    if-nez v2, :cond_5

    return-wide v0

    :cond_5
    const/4 v3, 0x0

    .line 667
    :goto_1
    array-length v8, v2

    if-ge v3, v8, :cond_9

    .line 668
    aget-object v8, v2, v3

    .line 669
    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "kgsl"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_8

    .line 670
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

    .line 671
    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v9

    if-nez v9, :cond_6

    .line 672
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

    .line 674
    :cond_6
    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_9

    .line 675
    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, v8}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    .line 676
    new-instance v3, Ljava/io/BufferedReader;

    invoke-direct {v3, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 677
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_7

    .line 679
    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    cmp-long v3, v6, v0

    if-lez v3, :cond_7

    .line 681
    div-long v8, v6, v4

    div-long/2addr v8, v4

    move-wide v6, v8

    .line 684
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

    .line 695
    invoke-virtual {p0, v0}, Lcom/ali/telescope/data/DeviceInfoManager;->getKgslFreq(Ljava/lang/String;)J

    move-result-wide v6

    :cond_a
    return-wide v6
.end method

.method public getGpuMaxFreq()J
    .locals 5

    .line 286
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->gpuMaxFreq:Ljava/lang/Long;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_1

    .line 287
    :cond_0
    invoke-virtual {p0}, Lcom/ali/telescope/data/DeviceInfoManager;->initGpuMaxFreq()V

    .line 289
    :cond_1
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->gpuMaxFreq:Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public getIsRooted()Z
    .locals 1

    .line 201
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->isRooted:Ljava/lang/Boolean;

    if-nez v0, :cond_0

    .line 202
    invoke-virtual {p0}, Lcom/ali/telescope/data/DeviceInfoManager;->initRooted()V

    .line 204
    :cond_0
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->isRooted:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method getKgslFreq(Ljava/lang/String;)J
    .locals 9

    const-wide/16 v0, 0x0

    .line 710
    :try_start_0
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 712
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 713
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    if-nez v2, :cond_0

    return-wide v0

    :cond_0
    const/4 v3, 0x0

    move-wide v4, v0

    .line 717
    :goto_0
    :try_start_1
    array-length v6, v2

    if-ge v3, v6, :cond_3

    .line 718
    aget-object v6, v2, v3

    if-eqz v6, :cond_1

    .line 719
    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "kgsl"

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-virtual {v6}, Ljava/io/File;->isDirectory()Z

    move-result v7

    if-eqz v7, :cond_1

    .line 720
    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, Lcom/ali/telescope/data/DeviceInfoManager;->getKgslFreq(Ljava/lang/String;)J

    move-result-wide v4

    cmp-long v6, v4, v0

    if-lez v6, :cond_1

    return-wide v4

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    move-wide v4, v0

    .line 727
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

    .line 728
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_4

    .line 729
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/max_gpuclk"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 731
    :cond_4
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 732
    new-instance p1, Ljava/io/FileReader;

    invoke-direct {p1, v2}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    .line 733
    new-instance v2, Ljava/io/BufferedReader;

    invoke-direct {v2, p1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 734
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_6

    .line 736
    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    cmp-long v4, v2, v0

    if-lez v4, :cond_5

    const-wide/16 v0, 0x3e8

    .line 738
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

    .line 741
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

.method public getMemoryThreshold()J
    .locals 2

    .line 222
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->memoryThreshold:Ljava/lang/Integer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-gtz v0, :cond_1

    .line 223
    :cond_0
    invoke-virtual {p0}, Lcom/ali/telescope/data/DeviceInfoManager;->initMemeryInfo()V

    .line 225
    :cond_1
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->memoryThreshold:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method

.method public getMobileBrand()Ljava/lang/String;
    .locals 1

    .line 318
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->mobileBrand:Ljava/lang/String;

    return-object v0
.end method

.method public getMobileModel()Ljava/lang/String;
    .locals 1

    .line 314
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->mobileModel:Ljava/lang/String;

    return-object v0
.end method

.method public getScreenDensity()F
    .locals 2

    .line 307
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->screenDensity:Ljava/lang/Float;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_1

    .line 308
    :cond_0
    invoke-virtual {p0}, Lcom/ali/telescope/data/DeviceInfoManager;->initScreenInfo()V

    .line 310
    :cond_1
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->screenDensity:Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    return v0
.end method

.method public getScreenHeight()I
    .locals 1

    .line 300
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->screenHeight:Ljava/lang/Integer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-gtz v0, :cond_1

    .line 301
    :cond_0
    invoke-virtual {p0}, Lcom/ali/telescope/data/DeviceInfoManager;->initScreenInfo()V

    .line 303
    :cond_1
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->screenHeight:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getScreenWidth()I
    .locals 1

    .line 293
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->screenWidth:Ljava/lang/Integer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-gtz v0, :cond_1

    .line 294
    :cond_0
    invoke-virtual {p0}, Lcom/ali/telescope/data/DeviceInfoManager;->initScreenInfo()V

    .line 296
    :cond_1
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->screenWidth:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public getStoreTotalSize()I
    .locals 1

    .line 326
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->storeTotalSize:Ljava/lang/Integer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-gtz v0, :cond_1

    .line 327
    :cond_0
    invoke-virtual {p0}, Lcom/ali/telescope/data/DeviceInfoManager;->initStorageInfo()V

    .line 329
    :cond_1
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->storeTotalSize:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public init(Landroid/content/Context;)V
    .locals 2

    .line 153
    iput-object p1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->mContext:Landroid/content/Context;

    .line 154
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-static {p1, v1}, Lcom/ali/telescope/util/c;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "gpu_cpu.info"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->mGpuInfoFilePath:Ljava/lang/String;

    .line 155
    invoke-virtual {p0}, Lcom/ali/telescope/data/DeviceInfoManager;->initMemeryInfo()V

    .line 156
    invoke-virtual {p0}, Lcom/ali/telescope/data/DeviceInfoManager;->initScreenInfo()V

    .line 157
    invoke-virtual {p0}, Lcom/ali/telescope/data/DeviceInfoManager;->initEmulator()V

    .line 158
    invoke-virtual {p0}, Lcom/ali/telescope/data/DeviceInfoManager;->initRooted()V

    .line 159
    invoke-virtual {p0}, Lcom/ali/telescope/data/DeviceInfoManager;->initStorageInfo()V

    .line 160
    invoke-direct {p0}, Lcom/ali/telescope/data/DeviceInfoManager;->initGpuAndCpuInfo()V

    return-void
.end method

.method initCpuArch()V
    .locals 5

    const-string v0, "UnKnown"

    .line 486
    iput-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuArch:Ljava/lang/String;

    const/4 v1, 0x0

    .line 489
    :try_start_0
    new-instance v2, Ljava/io/FileReader;

    const-string v3, "/proc/cpuinfo"

    invoke-direct {v2, v3}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    .line 490
    new-instance v3, Ljava/io/BufferedReader;

    invoke-direct {v3, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 492
    :try_start_1
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    :goto_0
    if-eqz v1, :cond_5

    const-string v2, "AArch"

    .line 494
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v4, "Intel(R)"

    if-nez v2, :cond_1

    :try_start_2
    const-string v2, "ARM"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "model name"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    .line 511
    :cond_0
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    :goto_1
    const-string v2, ": "

    .line 495
    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-gez v2, :cond_2

    goto :goto_0

    :cond_2
    add-int/lit8 v2, v2, 0x2

    .line 499
    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 500
    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    const/16 v2, 0x20

    .line 501
    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    goto :goto_2

    :cond_3
    const/16 v2, 0x29

    .line 503
    invoke-virtual {v1, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    :goto_2
    if-gtz v2, :cond_4

    goto :goto_0

    :cond_4
    const/4 v4, 0x0

    .line 508
    invoke-virtual {v1, v4, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuArch:Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 516
    :cond_5
    invoke-static {v3}, Lcom/ali/telescope/util/d;->closeQuietly(Ljava/io/Closeable;)V

    goto :goto_4

    :catchall_0
    move-exception v0

    move-object v1, v3

    goto :goto_5

    :catch_0
    move-object v1, v3

    goto :goto_3

    :catchall_1
    move-exception v0

    goto :goto_5

    .line 514
    :catch_1
    :goto_3
    :try_start_3
    iput-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuArch:Ljava/lang/String;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 516
    invoke-static {v1}, Lcom/ali/telescope/util/d;->closeQuietly(Ljava/io/Closeable;)V

    :goto_4
    return-void

    :goto_5
    invoke-static {v1}, Lcom/ali/telescope/util/d;->closeQuietly(Ljava/io/Closeable;)V

    throw v0
.end method

.method initCpuBranchAndModel()V
    .locals 9

    .line 420
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuModel:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuBrand:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 425
    sget-object v1, Landroid/os/Build;->HARDWARE:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    .line 426
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_17

    const-string v2, "EXYNOS"

    .line 431
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v0, "samsung"

    const-string v3, ""

    .line 432
    invoke-virtual {v1, v0, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_1
    :try_start_0
    const-string v3, "android.os.Build"

    .line 435
    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "getString"

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Class;

    .line 436
    const-class v7, Ljava/lang/String;

    const/4 v8, 0x0

    aput-object v7, v6, v8

    invoke-virtual {v3, v4, v6}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 437
    invoke-virtual {v3, v5}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 438
    const-class v4, Landroid/os/Build;

    new-array v5, v5, [Ljava/lang/Object;

    const-string v6, "ro.board.platform"

    aput-object v6, v5, v8

    invoke-virtual {v3, v4, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    if-eqz v3, :cond_2

    :try_start_1
    const-string v0, "mtk"

    .line 440
    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    if-eqz v0, :cond_2

    move-object v3, v1

    :catch_0
    :cond_2
    move-object v0, v3

    goto :goto_0

    :catch_1
    nop

    :goto_0
    if-eqz v1, :cond_4

    .line 447
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x4

    if-lt v3, v4, :cond_4

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "unknown"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "samsungexynos"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "mrvl"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_4

    :cond_3
    move-object v0, v1

    :cond_4
    :goto_1
    if-eqz v0, :cond_5

    .line 453
    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    :cond_5
    if-nez v0, :cond_6

    return-void

    .line 458
    :cond_6
    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_16

    const-string v2, "SMDK"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_16

    const-string v2, "UNIVERSAL"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_7

    goto/16 :goto_7

    :cond_7
    const-string v2, "MSM"

    .line 460
    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_15

    const-string v2, "APQ"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_15

    const-string v2, "QSD"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_8

    goto/16 :goto_6

    :cond_8
    const-string v2, "REDHOOKBAY"

    .line 462
    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_14

    const-string v2, "MOOREFIELD"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_14

    const-string v2, "MERRIFIELD"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_9

    goto/16 :goto_5

    :cond_9
    const-string v2, "MT"

    .line 464
    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_a

    const-string v1, "\u8054\u53d1\u79d1"

    .line 465
    iput-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuBrand:Ljava/lang/String;

    goto/16 :goto_8

    :cond_a
    const-string v2, "OMAP"

    .line 466
    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_b

    const-string v1, "\u5fb7\u5dde\u4eea\u5668"

    .line 467
    iput-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuBrand:Ljava/lang/String;

    goto/16 :goto_8

    :cond_b
    const-string v2, "PXA"

    .line 468
    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_c

    const-string v1, "Marvell"

    .line 469
    iput-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuBrand:Ljava/lang/String;

    goto :goto_8

    :cond_c
    const-string v2, "HI"

    .line 470
    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_13

    const-string v2, "K3"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_d

    goto :goto_4

    :cond_d
    const-string v2, "SP"

    .line 472
    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_12

    const-string v2, "SC"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_e

    goto :goto_3

    :cond_e
    const-string v2, "TEGRA"

    .line 474
    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const-string v3, "NVIDIA"

    if-nez v2, :cond_11

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_f

    goto :goto_2

    :cond_f
    const-string v2, "LC"

    .line 476
    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_10

    const-string v1, "\u8054\u82af\u79d1\u6280"

    .line 477
    iput-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuBrand:Ljava/lang/String;

    goto :goto_8

    .line 479
    :cond_10
    iput-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuBrand:Ljava/lang/String;

    goto :goto_8

    .line 475
    :cond_11
    :goto_2
    iput-object v3, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuBrand:Ljava/lang/String;

    goto :goto_8

    :cond_12
    :goto_3
    const-string v1, "\u5c55\u8baf"

    .line 473
    iput-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuBrand:Ljava/lang/String;

    goto :goto_8

    :cond_13
    :goto_4
    const-string v1, "\u534e\u4e3a\u6d77\u601d"

    .line 471
    iput-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuBrand:Ljava/lang/String;

    goto :goto_8

    :cond_14
    :goto_5
    const-string v1, "\u82f1\u7279\u5c14"

    .line 463
    iput-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuBrand:Ljava/lang/String;

    goto :goto_8

    :cond_15
    :goto_6
    const-string v1, "\u9ad8\u901a"

    .line 461
    iput-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuBrand:Ljava/lang/String;

    goto :goto_8

    :cond_16
    :goto_7
    const-string v1, "\u4e09\u661f"

    .line 459
    iput-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuBrand:Ljava/lang/String;

    .line 481
    :goto_8
    iput-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuModel:Ljava/lang/String;

    :cond_17
    return-void
.end method

.method initCpuFreq()V
    .locals 6

    .line 526
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuFreqArray:[F

    if-nez v0, :cond_0

    .line 527
    invoke-virtual {p0}, Lcom/ali/telescope/data/DeviceInfoManager;->getCpuProcessCount()I

    move-result v0

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuFreqArray:[F

    :cond_0
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x0

    .line 530
    :try_start_0
    invoke-virtual {p0}, Lcom/ali/telescope/data/DeviceInfoManager;->getCpuProcessCount()I

    move-result v3

    if-ge v1, v3, :cond_5

    .line 531
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "/sys/devices/system/cpu/cpu"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "/cpufreq/cpuinfo_max_freq"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 532
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_1

    .line 535
    :cond_1
    new-instance v4, Ljava/io/FileReader;

    invoke-direct {v4, v3}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    .line 536
    new-instance v3, Ljava/io/BufferedReader;

    invoke-direct {v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 538
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    .line 539
    invoke-virtual {v4}, Ljava/io/FileReader;->close()V

    if-eqz v3, :cond_4

    .line 541
    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    long-to-float v3, v3

    const v4, 0x49742400    # 1000000.0f

    div-float/2addr v3, v4

    .line 543
    iget-object v4, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuFreqArray:[F

    aput v3, v4, v1

    .line 544
    iget-object v4, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuMaxFreq:Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    cmpg-float v4, v4, v3

    if-gez v4, :cond_2

    .line 545
    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    iput-object v4, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuMaxFreq:Ljava/lang/Float;

    .line 547
    :cond_2
    iget-object v4, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuMinFreq:Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    cmpg-float v4, v4, v2

    if-gtz v4, :cond_3

    .line 548
    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    iput-object v3, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuMinFreq:Ljava/lang/Float;

    goto :goto_1

    .line 550
    :cond_3
    iget-object v4, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuMinFreq:Ljava/lang/Float;

    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    cmpl-float v4, v4, v3

    if-lez v4, :cond_4

    .line 551
    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    iput-object v3, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuMinFreq:Ljava/lang/Float;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_4
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catch_0
    nop

    .line 560
    :cond_5
    iget-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuMinFreq:Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_6

    .line 561
    iget-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuMaxFreq:Ljava/lang/Float;

    iput-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuMinFreq:Ljava/lang/Float;

    .line 564
    :cond_6
    iget-boolean v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->mIsGpuFileExist:Z

    if-eqz v1, :cond_7

    .line 565
    iput-boolean v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->mIsGpuFileExist:Z

    .line 566
    invoke-virtual {p0}, Lcom/ali/telescope/data/DeviceInfoManager;->saveCpuAndGpuInfo()V

    :cond_7
    return-void
.end method

.method initCpuProcessCount()V
    .locals 1

    .line 521
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuProcessCount:Ljava/lang/Integer;

    return-void
.end method

.method initEmulator()V
    .locals 6

    :try_start_0
    const-string v0, "android.os.SystemProperties"

    .line 357
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "get"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    .line 358
    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "ro.kernel.qemu"

    aput-object v3, v2, v5

    .line 359
    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "1"

    .line 360
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->isEmulator:Ljava/lang/Boolean;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 368
    invoke-virtual {v0}, Ljava/lang/reflect/InvocationTargetException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception v0

    .line 366
    invoke-virtual {v0}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    goto :goto_0

    :catch_2
    move-exception v0

    .line 364
    invoke-virtual {v0}, Ljava/lang/NoSuchMethodException;->printStackTrace()V

    goto :goto_0

    :catch_3
    move-exception v0

    .line 362
    invoke-virtual {v0}, Ljava/lang/ClassNotFoundException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public initGpuBranchAndModelAsyc(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method initGpuMaxFreq()V
    .locals 2

    .line 606
    invoke-virtual {p0}, Lcom/ali/telescope/data/DeviceInfoManager;->getGpuFreq()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->gpuMaxFreq:Ljava/lang/Long;

    return-void
.end method

.method initMemeryInfo()V
    .locals 8

    .line 377
    new-instance v0, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v0}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 378
    iget-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->mContext:Landroid/content/Context;

    const-string v2, "activity"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager;

    .line 379
    invoke-virtual {v1, v0}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 382
    iget-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->apiLevel:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const-wide/16 v2, 0x0

    const/16 v4, 0x10

    if-lt v1, v4, :cond_0

    .line 384
    :try_start_0
    iget-wide v4, v0, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    const-wide/16 v6, 0x400

    div-long/2addr v4, v6

    div-long/2addr v4, v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 386
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    move-wide v4, v2

    :goto_0
    cmp-long v1, v4, v2

    if-nez v1, :cond_1

    .line 391
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->getTotalMemFromFile()I

    move-result v1

    int-to-long v4, v1

    :cond_1
    const-wide/16 v1, 0x200

    const-wide/16 v6, 0x100

    cmp-long v3, v4, v6

    if-gez v3, :cond_2

    move-wide v4, v6

    goto :goto_2

    :cond_2
    cmp-long v3, v4, v1

    if-gez v3, :cond_3

    move-wide v4, v1

    goto :goto_2

    :cond_3
    const/4 v1, 0x1

    :goto_1
    const/16 v2, 0x14

    if-gt v1, v2, :cond_5

    mul-int/lit16 v2, v1, 0x400

    int-to-long v2, v2

    cmp-long v6, v4, v2

    if-gez v6, :cond_4

    move-wide v4, v2

    goto :goto_2

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 408
    :cond_5
    :goto_2
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iput-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->deviceTotalMemory:Ljava/lang/Long;

    .line 411
    :try_start_1
    iget-wide v0, v0, Landroid/app/ActivityManager$MemoryInfo;->threshold:J

    long-to-int v1, v0

    div-int/lit16 v1, v1, 0x400

    div-int/lit16 v1, v1, 0x400

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->memoryThreshold:Ljava/lang/Integer;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :catchall_1
    const/16 v0, 0x40

    .line 413
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->memoryThreshold:Ljava/lang/Integer;

    :goto_3
    return-void
.end method

.method initRooted()V
    .locals 6

    const/4 v0, 0x0

    .line 336
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->isRooted:Ljava/lang/Boolean;

    const-string v1, "/system/bin/su"

    const-string v2, "/system/xbin/su"

    const-string v3, "/system/sbin/su"

    const-string v4, "/sbin/su"

    const-string v5, "/vendor/bin/su"

    .line 338
    filled-new-array {v1, v2, v3, v4, v5}, [Ljava/lang/String;

    move-result-object v1

    :goto_0
    const/4 v2, 0x5

    if-ge v0, v2, :cond_1

    .line 343
    :try_start_0
    new-instance v2, Ljava/io/File;

    aget-object v3, v1, v0

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 344
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v0, 0x1

    .line 345
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->isRooted:Ljava/lang/Boolean;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :catch_0
    :cond_1
    :goto_1
    return-void
.end method

.method initScreenInfo()V
    .locals 2

    .line 573
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 575
    iget v1, v0, Landroid/util/DisplayMetrics;->density:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iput-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->screenDensity:Ljava/lang/Float;

    .line 576
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->screenWidth:Ljava/lang/Integer;

    .line 577
    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->screenHeight:Ljava/lang/Integer;

    :cond_0
    return-void
.end method

.method initStorageInfo()V
    .locals 7

    .line 583
    :try_start_0
    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 584
    new-instance v1, Landroid/os/StatFs;

    invoke-direct {v1, v0}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    const-wide/16 v2, 0x0

    .line 587
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x12

    if-lt v0, v4, :cond_0

    .line 588
    invoke-virtual {v1}, Landroid/os/StatFs;->getBlockSizeLong()J

    move-result-wide v5

    goto :goto_0

    .line 590
    :cond_0
    invoke-virtual {v1}, Landroid/os/StatFs;->getBlockSize()I

    move-result v0

    int-to-long v5, v0

    .line 592
    :goto_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v4, :cond_1

    .line 593
    invoke-virtual {v1}, Landroid/os/StatFs;->getBlockCountLong()J

    move-result-wide v2

    goto :goto_1

    .line 595
    :cond_1
    invoke-virtual {v1}, Landroid/os/StatFs;->getBlockCount()I

    move-result v0

    int-to-long v5, v0

    :goto_1
    mul-long v5, v5, v2

    const-wide/16 v0, 0x400

    .line 597
    div-long/2addr v5, v0

    div-long/2addr v5, v0

    long-to-int v0, v5

    .line 598
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->storeTotalSize:Ljava/lang/Integer;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public isEmulator()Z
    .locals 1

    .line 208
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->isEmulator:Ljava/lang/Boolean;

    if-nez v0, :cond_0

    .line 209
    invoke-virtual {p0}, Lcom/ali/telescope/data/DeviceInfoManager;->initEmulator()V

    .line 211
    :cond_0
    iget-object v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->isEmulator:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method readCpuAndGpuInfo()V
    .locals 6

    .line 766
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->mGpuInfoFilePath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 768
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_6

    const/4 v1, 0x1

    .line 769
    iput-boolean v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->mIsGpuFileExist:Z

    const/4 v1, 0x0

    .line 772
    :try_start_0
    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, v0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    .line 773
    new-instance v0, Ljava/io/BufferedReader;

    invoke-direct {v0, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 774
    :try_start_1
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuBrand:Ljava/lang/String;

    .line 775
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuModel:Ljava/lang/String;

    .line 776
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuArch:Ljava/lang/String;

    .line 777
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 779
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuProcessCount:Ljava/lang/Integer;

    .line 781
    :cond_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 783
    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iput-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuMaxFreq:Ljava/lang/Float;

    .line 798
    :cond_1
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 800
    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iput-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->gpuMaxFreq:Ljava/lang/Long;

    .line 802
    :cond_2
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 804
    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iput-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuMinFreq:Ljava/lang/Float;

    .line 805
    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_3

    .line 806
    iget-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuMaxFreq:Ljava/lang/Float;

    iput-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuMinFreq:Ljava/lang/Float;

    .line 809
    :cond_3
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    .line 810
    iget-object v2, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuFreqArray:[F

    if-nez v2, :cond_4

    .line 811
    invoke-virtual {p0}, Lcom/ali/telescope/data/DeviceInfoManager;->getCpuProcessCount()I

    move-result v2

    new-array v2, v2, [F

    iput-object v2, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuFreqArray:[F
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :cond_4
    if-eqz v1, :cond_5

    :try_start_2
    const-string v2, ","

    .line 815
    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 816
    array-length v2, v1

    if-lez v2, :cond_5

    const/4 v2, 0x0

    .line 817
    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_5

    .line 818
    iget-object v3, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuFreqArray:[F

    aget-object v4, v1, v2

    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4

    aput v4, v3, v2
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catch_0
    move-exception v1

    .line 824
    :try_start_3
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catch_1
    move-exception v1

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object v5, v1

    move-object v1, v0

    move-object v0, v5

    goto :goto_3

    :catch_2
    move-exception v0

    move-object v5, v1

    move-object v1, v0

    move-object v0, v5

    .line 828
    :goto_1
    :try_start_4
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 830
    :cond_5
    :goto_2
    invoke-static {v0}, Lcom/ali/telescope/util/d;->closeQuietly(Ljava/io/Closeable;)V

    goto :goto_4

    :catchall_1
    move-exception v1

    :goto_3
    invoke-static {v0}, Lcom/ali/telescope/util/d;->closeQuietly(Ljava/io/Closeable;)V

    throw v1

    :cond_6
    :goto_4
    return-void
.end method

.method declared-synchronized saveCpuAndGpuInfo()V
    .locals 6

    monitor-enter p0

    .line 840
    :try_start_0
    iget-boolean v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->mIsGpuFileExist:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v0, :cond_0

    .line 841
    monitor-exit p0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 843
    :try_start_1
    iput-boolean v0, p0, Lcom/ali/telescope/data/DeviceInfoManager;->mIsGpuFileExist:Z

    const/4 v1, 0x0

    .line 846
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/ali/telescope/data/DeviceInfoManager;->mGpuInfoFilePath:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 847
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 848
    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :cond_1
    const/4 v3, 0x0

    .line 851
    :try_start_2
    new-instance v4, Ljava/io/BufferedWriter;

    new-instance v5, Ljava/io/FileWriter;

    invoke-direct {v5, v2}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    invoke-direct {v4, v5}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 852
    :try_start_3
    iget-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuBrand:Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 853
    invoke-virtual {v4}, Ljava/io/BufferedWriter;->newLine()V

    .line 854
    iget-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuModel:Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 855
    invoke-virtual {v4}, Ljava/io/BufferedWriter;->newLine()V

    .line 856
    iget-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuArch:Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 857
    invoke-virtual {v4}, Ljava/io/BufferedWriter;->newLine()V

    .line 858
    iget-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuProcessCount:Ljava/lang/Integer;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 859
    invoke-virtual {v4}, Ljava/io/BufferedWriter;->newLine()V

    .line 860
    iget-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuMaxFreq:Ljava/lang/Float;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 865
    invoke-virtual {v4}, Ljava/io/BufferedWriter;->newLine()V

    .line 866
    iget-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->gpuMaxFreq:Ljava/lang/Long;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 867
    invoke-virtual {v4}, Ljava/io/BufferedWriter;->newLine()V

    .line 868
    iget-object v1, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuMinFreq:Ljava/lang/Float;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 869
    invoke-virtual {v4}, Ljava/io/BufferedWriter;->newLine()V

    .line 870
    new-instance v1, Ljava/lang/StringBuilder;

    const/16 v2, 0x32

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 871
    iget-object v2, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuFreqArray:[F

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuFreqArray:[F

    array-length v2, v2

    if-lez v2, :cond_3

    const/4 v2, 0x0

    .line 872
    :goto_0
    iget-object v5, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuFreqArray:[F

    array-length v5, v5

    if-ge v2, v5, :cond_3

    .line 873
    iget-object v5, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuFreqArray:[F

    aget v5, v5, v2

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 874
    iget-object v5, p0, Lcom/ali/telescope/data/DeviceInfoManager;->cpuFreqArray:[F

    array-length v5, v5

    sub-int/2addr v5, v0

    if-ge v2, v5, :cond_2

    const/16 v5, 0x2c

    .line 875
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 879
    :cond_3
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 880
    invoke-virtual {v4}, Ljava/io/BufferedWriter;->flush()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 885
    :try_start_4
    invoke-static {v4}, Lcom/ali/telescope/util/d;->closeQuietly(Ljava/io/Closeable;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object v1, v4

    goto :goto_3

    :catch_0
    move-exception v0

    move-object v1, v4

    goto :goto_1

    :catchall_1
    move-exception v0

    goto :goto_3

    :catch_1
    move-exception v0

    .line 882
    :goto_1
    :try_start_5
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 883
    iput-boolean v3, p0, Lcom/ali/telescope/data/DeviceInfoManager;->mIsGpuFileExist:Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 885
    :try_start_6
    invoke-static {v1}, Lcom/ali/telescope/util/d;->closeQuietly(Ljava/io/Closeable;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 887
    :goto_2
    monitor-exit p0

    return-void

    .line 885
    :goto_3
    :try_start_7
    invoke-static {v1}, Lcom/ali/telescope/util/d;->closeQuietly(Ljava/io/Closeable;)V

    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    move-exception v0

    monitor-exit p0

    throw v0
.end method

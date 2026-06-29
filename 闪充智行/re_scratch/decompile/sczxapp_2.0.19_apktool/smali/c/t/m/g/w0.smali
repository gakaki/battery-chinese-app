.class public Lc/t/m/g/w0;
.super Ljava/lang/Object;
.source "TML"


# static fields
.field public static final a:[Ljava/lang/String;

.field public static b:[I = null

.field public static volatile c:Lc/t/m/g/w0; = null

.field public static d:Ljava/lang/String; = "armeabi"

.field public static e:I = 0x4


# direct methods
.method public static constructor <clinit>()V
    .locals 8

    .line 1
    const-string v6, "x86_64"

    const-string v7, "mips64"

    const-string v0, "dex"

    const-string v1, "dex"

    const-string v2, "arm64-v8a"

    const-string v3, "armeabi-v7a"

    const-string v4, "armeabi"

    const-string v5, "x86"

    filled-new-array/range {v0 .. v7}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lc/t/m/g/w0;->a:[Ljava/lang/String;

    const/16 v0, 0x8

    .line 2
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lc/t/m/g/w0;->b:[I

    return-void

    :array_0
    .array-data 4
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    invoke-virtual {p0, p1}, Lc/t/m/g/w0;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lc/t/m/g/w0;->d:Ljava/lang/String;

    .line 4
    invoke-virtual {p0, p1}, Lc/t/m/g/w0;->a(Ljava/lang/String;)I

    move-result p1

    sput p1, Lc/t/m/g/w0;->e:I

    return-void
.end method

.method public static b(Landroid/content/Context;)Lc/t/m/g/w0;
    .locals 2

    .line 1
    sget-object v0, Lc/t/m/g/w0;->c:Lc/t/m/g/w0;

    if-nez v0, :cond_1

    .line 2
    const-class v0, Lc/t/m/g/w0;

    monitor-enter v0

    .line 3
    :try_start_0
    sget-object v1, Lc/t/m/g/w0;->c:Lc/t/m/g/w0;

    if-nez v1, :cond_0

    .line 4
    new-instance v1, Lc/t/m/g/w0;

    invoke-direct {v1, p0}, Lc/t/m/g/w0;-><init>(Landroid/content/Context;)V

    sput-object v1, Lc/t/m/g/w0;->c:Lc/t/m/g/w0;

    .line 6
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 8
    :cond_1
    :goto_0
    sget-object p0, Lc/t/m/g/w0;->c:Lc/t/m/g/w0;

    return-object p0
.end method

.method public static b()Z
    .locals 4

    const-string v0, "JudeCpuAbiHandler"

    const-string v1, "CpuAbi is "

    const-string v2, ""

    .line 9
    :try_start_0
    invoke-static {}, Lc/t/m/g/x3;->a()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lc/t/m/g/w0;->b(Landroid/content/Context;)Lc/t/m/g/w0;

    move-result-object v3

    invoke-virtual {v3}, Lc/t/m/g/w0;->a()Ljava/lang/String;

    move-result-object v2

    .line 10
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lc/t/m/g/u4;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    const-string v3, "judgeCpuAbi exception"

    .line 12
    invoke-static {v0, v3, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    const-string v0, "arm64-v8a"

    .line 14
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method


# virtual methods
.method public final a(Ljava/lang/String;)I
    .locals 4

    const/4 v0, 0x4

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    .line 37
    :goto_0
    sget-object v2, Lc/t/m/g/w0;->a:[Ljava/lang/String;

    array-length v3, v2

    if-ge v1, v3, :cond_2

    .line 38
    aget-object v2, v2, v1

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method public a()Ljava/lang/String;
    .locals 5

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "current process cpuabi get is "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lc/t/m/g/w0;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "JudeCpuAbiHandler"

    invoke-static {v1, v0}, Lc/t/m/g/u4;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    sget-object v0, Lc/t/m/g/w0;->a:[Ljava/lang/String;

    const/4 v2, 0x3

    aget-object v3, v0, v2

    sget-object v4, Lc/t/m/g/w0;->d:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    sget-object v3, Lc/t/m/g/w0;->b:[I

    aget v2, v3, v2

    if-nez v2, :cond_0

    const/4 v2, 0x4

    .line 4
    aget-object v0, v0, v2

    sput-object v0, Lc/t/m/g/w0;->d:Ljava/lang/String;

    .line 5
    sput v2, Lc/t/m/g/w0;->e:I

    .line 6
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "current is armv7a,but not in assets,so use armeabi replace "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lc/t/m/g/w0;->d:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " id="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v2, Lc/t/m/g/w0;->e:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lc/t/m/g/u4;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 8
    :cond_0
    sget-object v0, Lc/t/m/g/w0;->d:Ljava/lang/String;

    return-object v0
.end method

.method public final a(Landroid/content/Context;)Ljava/lang/String;
    .locals 5

    const-string v0, "Build.CPUABI="

    .line 9
    invoke-virtual {p0, p1}, Lc/t/m/g/w0;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "JudeCpuAbiHandler"

    if-eqz v1, :cond_0

    const-string v3, "getError"

    .line 10
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 11
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "getPrimaryCpuAbi="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lc/t/m/g/u4;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    .line 15
    :cond_0
    :try_start_0
    invoke-virtual {p0, p1}, Lc/t/m/g/w0;->d(Landroid/content/Context;)Z

    move-result p1

    const/16 v3, 0x17

    const/4 v4, 0x0

    if-eqz p1, :cond_1

    .line 16
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p1, v3, :cond_1

    .line 17
    sget-object p1, Landroid/os/Build;->SUPPORTED_64_BIT_ABIS:[Ljava/lang/String;

    .line 18
    aget-object p1, p1, v4

    return-object p1

    .line 19
    :cond_1
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p1, v3, :cond_3

    .line 20
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Landroid/os/Build;->CPU_ABI:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lc/t/m/g/u4;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 21
    :goto_0
    sget-object v0, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    array-length v0, v0

    if-ge p1, v0, :cond_2

    .line 22
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "support abis "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    aget-object v1, v1, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lc/t/m/g/u4;->b(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 24
    :cond_2
    sget-object p1, Landroid/os/Build;->SUPPORTED_32_BIT_ABIS:[Ljava/lang/String;

    aget-object p1, p1, v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :cond_3
    return-object v1

    :catchall_0
    move-exception p1

    const-string v0, ""

    .line 28
    invoke-static {v2, v0, p1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 31
    sget-object p1, Landroid/os/Build;->CPU_ABI:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lc/t/m/g/w0;->b(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 32
    sget-object p1, Landroid/os/Build;->CPU_ABI:Ljava/lang/String;

    return-object p1

    .line 35
    :cond_4
    sget-object p1, Landroid/os/Build;->CPU_ABI2:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lc/t/m/g/w0;->b(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 36
    sget-object p1, Landroid/os/Build;->CPU_ABI2:Ljava/lang/String;

    return-object p1

    :cond_5
    const-string p1, "armeabi"

    return-object p1
.end method

.method public final b(Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    .line 15
    :goto_0
    sget-object v2, Lc/t/m/g/w0;->a:[Ljava/lang/String;

    array-length v3, v2

    if-ge v1, v3, :cond_2

    .line 16
    aget-object v2, v2, v1

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method public final c(Landroid/content/Context;)Ljava/lang/String;
    .locals 4

    const-string v0, "JudeCpuAbiHandler"

    const-string v1, "primaryCpuAbi : "

    .line 1
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 2
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x0

    invoke-virtual {v2, p1, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    .line 3
    const-class v2, Landroid/content/pm/ApplicationInfo;

    const-string v3, "primaryCpuAbi"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x1

    .line 4
    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 5
    invoke-virtual {v2, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lc/t/m/g/u4;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception p1

    const-string v1, ""

    .line 9
    invoke-static {v0, v1, p1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const-string p1, "getError"

    return-object p1
.end method

.method public final d(Landroid/content/Context;)Z
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    const-string v2, "JudeCpuAbiHandler"

    if-lt v0, v1, :cond_0

    .line 2
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Android API more than or equal 23,android.os.Process.is64Bit="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lc/t/m/g/e8$$ExternalSyntheticApiModelOutline3;->m()Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lc/t/m/g/u4;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    invoke-static {}, Lc/t/m/g/e8$$ExternalSyntheticApiModelOutline3;->m()Z

    move-result p1

    return p1

    .line 6
    :cond_0
    const-string v0, "Android API more or equal 21,maye 64 bit."

    .line 9
    invoke-static {v2, v0}, Lc/t/m/g/u4;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 10
    sget-object v0, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    .line 12
    array-length v1, v0

    const/4 v3, 0x0

    const-string v4, ""

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v1, :cond_1

    aget-object v6, v0, v5

    .line 14
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ","

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 16
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Android support abis is "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lc/t/m/g/u4;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 17
    const-string v0, "64"

    invoke-virtual {v4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 18
    invoke-virtual {p0, p1}, Lc/t/m/g/w0;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    if-nez p1, :cond_2

    const-string p1, "primaryAbi is null,app has no other so,process run in default,support abis contains 64,so is 64 bit"

    .line 20
    invoke-static {v2, p1}, Lc/t/m/g/u4;->c(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    .line 23
    :cond_2
    const-string v4, "getError"

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    .line 28
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3

    const-string p1, "primaryCpuAbi contains 64,so process is 64bit"

    .line 29
    invoke-static {v2, p1}, Lc/t/m/g/u4;->c(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_3
    const-string p1, "primaryCpuAbi no contains 64,so process is 32bit"

    .line 32
    invoke-static {v2, p1}, Lc/t/m/g/u4;->c(Ljava/lang/String;Ljava/lang/String;)V

    return v3

    :cond_4
    const-string p1, "primaryCpuAbi getError, may be reflect error"

    .line 33
    invoke-static {v2, p1}, Lc/t/m/g/u4;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1

    .line 45
    :cond_5
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "support abis is :"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ",must be 32 bit"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lc/t/m/g/u4;->c(Ljava/lang/String;Ljava/lang/String;)V

    return v3
.end method

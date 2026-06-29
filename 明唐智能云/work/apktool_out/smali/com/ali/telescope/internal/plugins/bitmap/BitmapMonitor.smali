.class public Lcom/ali/telescope/internal/plugins/bitmap/BitmapMonitor;
.super Ljava/lang/Object;
.source "BitmapMonitor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ali/telescope/internal/plugins/bitmap/BitmapMonitor$a;
    }
.end annotation


# static fields
.field private static isInit:Z

.field private static main_threshold:I

.field private static non_main_threshold:I

.field private static sCallBack:Lcom/ali/telescope/internal/plugins/bitmap/BitmapMonitor$a;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static native debug()V
.end method

.method private static dumpStack(I)V
    .locals 4

    .line 89
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 91
    sget v0, Lcom/ali/telescope/internal/plugins/bitmap/BitmapMonitor;->main_threshold:I

    if-le p0, v0, :cond_2

    .line 92
    new-instance v0, Ljava/lang/Throwable;

    invoke-direct {v0}, Ljava/lang/Throwable;-><init>()V

    .line 93
    sget-object v1, Lcom/ali/telescope/internal/plugins/bitmap/BitmapMonitor;->sCallBack:Lcom/ali/telescope/internal/plugins/bitmap/BitmapMonitor$a;

    if-eqz v1, :cond_2

    .line 94
    invoke-interface {v1, p0, v0, v2}, Lcom/ali/telescope/internal/plugins/bitmap/BitmapMonitor$a;->a(ILjava/lang/Throwable;Z)V

    goto :goto_1

    .line 98
    :cond_1
    sget v0, Lcom/ali/telescope/internal/plugins/bitmap/BitmapMonitor;->non_main_threshold:I

    if-le p0, v0, :cond_2

    .line 99
    new-instance v0, Ljava/lang/Throwable;

    invoke-direct {v0}, Ljava/lang/Throwable;-><init>()V

    .line 100
    sget-object v1, Lcom/ali/telescope/internal/plugins/bitmap/BitmapMonitor;->sCallBack:Lcom/ali/telescope/internal/plugins/bitmap/BitmapMonitor$a;

    if-eqz v1, :cond_2

    .line 101
    invoke-interface {v1, p0, v0, v3}, Lcom/ali/telescope/internal/plugins/bitmap/BitmapMonitor$a;->a(ILjava/lang/Throwable;Z)V

    :cond_2
    :goto_1
    return-void
.end method

.method private static native hookNativeDecodeAsset(Ljava/lang/reflect/Method;)V
.end method

.method private static native hookNativeDecodeByteArray(Ljava/lang/reflect/Method;)V
.end method

.method private static native hookNativeDecodeFileDescriptor(Ljava/lang/reflect/Method;)V
.end method

.method private static native hookNativeDecodeStream(Ljava/lang/reflect/Method;)V
.end method

.method public static init(II)V
    .locals 8

    .line 50
    const-class v0, [B

    const-class v1, Lcom/ali/telescope/internal/plugins/bitmap/BitmapMonitor;

    invoke-static {}, Lcom/ali/telescope/internal/plugins/bitmap/BitmapMonitor;->isSupport()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 51
    sget-boolean v2, Lcom/ali/telescope/internal/plugins/bitmap/BitmapMonitor;->isInit:Z

    if-nez v2, :cond_0

    .line 52
    sput p0, Lcom/ali/telescope/internal/plugins/bitmap/BitmapMonitor;->main_threshold:I

    .line 53
    sput p1, Lcom/ali/telescope/internal/plugins/bitmap/BitmapMonitor;->non_main_threshold:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    :try_start_0
    const-string v4, "dumpStack"

    new-array v5, v3, [Ljava/lang/Class;

    .line 55
    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v5, v2

    invoke-virtual {v1, v4, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    .line 56
    invoke-virtual {v4, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 57
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v5, p0, v3, v1, v4}, Lcom/ali/telescope/internal/plugins/bitmap/BitmapMonitor;->nativeInit(IIZLjava/lang/Class;Ljava/lang/reflect/Method;)V

    .line 59
    const-class p0, Landroid/graphics/BitmapFactory;

    const-string p1, "nativeDecodeAsset"

    const/4 v1, 0x3

    new-array v4, v1, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v2

    const-class v5, Landroid/graphics/Rect;

    aput-object v5, v4, v3

    const-class v5, Landroid/graphics/BitmapFactory$Options;

    const/4 v6, 0x2

    aput-object v5, v4, v6

    invoke-virtual {p0, p1, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 60
    invoke-static {p0}, Lcom/ali/telescope/internal/plugins/bitmap/BitmapMonitor;->hookNativeDecodeAsset(Ljava/lang/reflect/Method;)V

    .line 62
    const-class p0, Landroid/graphics/BitmapFactory;

    const-string p1, "nativeDecodeStream"

    const/4 v4, 0x4

    new-array v5, v4, [Ljava/lang/Class;

    const-class v7, Ljava/io/InputStream;

    aput-object v7, v5, v2

    aput-object v0, v5, v3

    const-class v7, Landroid/graphics/Rect;

    aput-object v7, v5, v6

    const-class v7, Landroid/graphics/BitmapFactory$Options;

    aput-object v7, v5, v1

    invoke-virtual {p0, p1, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 63
    invoke-static {p0}, Lcom/ali/telescope/internal/plugins/bitmap/BitmapMonitor;->hookNativeDecodeStream(Ljava/lang/reflect/Method;)V

    .line 65
    const-class p0, Landroid/graphics/BitmapFactory;

    const-string p1, "nativeDecodeFileDescriptor"

    new-array v5, v1, [Ljava/lang/Class;

    const-class v7, Ljava/io/FileDescriptor;

    aput-object v7, v5, v2

    const-class v7, Landroid/graphics/Rect;

    aput-object v7, v5, v3

    const-class v7, Landroid/graphics/BitmapFactory$Options;

    aput-object v7, v5, v6

    invoke-virtual {p0, p1, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 66
    invoke-static {p0}, Lcom/ali/telescope/internal/plugins/bitmap/BitmapMonitor;->hookNativeDecodeFileDescriptor(Ljava/lang/reflect/Method;)V

    .line 68
    const-class p0, Landroid/graphics/BitmapFactory;

    const-string p1, "nativeDecodeByteArray"

    new-array v4, v4, [Ljava/lang/Class;

    aput-object v0, v4, v2

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v0, v4, v3

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v0, v4, v6

    const-class v0, Landroid/graphics/BitmapFactory$Options;

    aput-object v0, v4, v1

    invoke-virtual {p0, p1, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 69
    invoke-static {p0}, Lcom/ali/telescope/internal/plugins/bitmap/BitmapMonitor;->hookNativeDecodeByteArray(Ljava/lang/reflect/Method;)V
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 72
    invoke-virtual {p0}, Ljava/lang/NoSuchMethodException;->printStackTrace()V

    new-array p1, v3, [Ljava/lang/String;

    .line 73
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Bitmap Monitor Failed ==== > "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    aput-object p0, p1, v2

    const-string p0, ""

    invoke-static {p0, p1}, Lcom/ali/telescope/util/TelescopeLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 75
    :goto_0
    sput-boolean v3, Lcom/ali/telescope/internal/plugins/bitmap/BitmapMonitor;->isInit:Z

    :cond_0
    return-void
.end method

.method public static isSupport()Z
    .locals 2

    .line 40
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private static native nativeInit(IIZLjava/lang/Class;Ljava/lang/reflect/Method;)V
.end method

.method public static setCallBack(Lcom/ali/telescope/internal/plugins/bitmap/BitmapMonitor$a;)V
    .locals 0

    .line 84
    sput-object p0, Lcom/ali/telescope/internal/plugins/bitmap/BitmapMonitor;->sCallBack:Lcom/ali/telescope/internal/plugins/bitmap/BitmapMonitor$a;

    return-void
.end method

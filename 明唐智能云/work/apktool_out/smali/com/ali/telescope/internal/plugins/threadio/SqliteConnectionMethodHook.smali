.class public Lcom/ali/telescope/internal/plugins/threadio/SqliteConnectionMethodHook;
.super Ljava/lang/Object;
.source "SqliteConnectionMethodHook.java"


# static fields
.field private static Y:Z


# direct methods
.method public static a(ILjava/lang/Class;Ljava/lang/reflect/Method;)V
    .locals 4

    const/4 v0, 0x1

    .line 26
    :try_start_0
    sget-boolean v1, Lcom/ali/telescope/internal/plugins/threadio/SqliteConnectionMethodHook;->Y:Z

    if-nez v1, :cond_0

    .line 27
    invoke-static {}, Lcom/ali/telescope/internal/plugins/threadio/SqliteConnectionMethodHook;->isSupport()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 28
    invoke-static {}, Lcom/ali/telescope/internal/plugins/b;->d()V

    .line 30
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-static {}, Lcom/ali/telescope/internal/plugins/threadio/SqliteConnectionMethodHook;->isArt()Z

    move-result v2

    invoke-static {v1, v2, p0, p1, p2}, Lcom/ali/telescope/internal/plugins/threadio/SqliteConnectionMethodHook;->init(IZILjava/lang/Class;Ljava/lang/reflect/Method;)V

    const-string p0, "android.database.sqlite.SQLiteConnection"

    .line 32
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p0

    const-string p1, "nativeExecute"

    const/4 p2, 0x2

    new-array v1, p2, [Ljava/lang/Class;

    .line 33
    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v2, v1, v0

    invoke-virtual {p0, p1, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 34
    invoke-static {p1}, Lcom/ali/telescope/internal/plugins/threadio/SqliteConnectionMethodHook;->hookNativeExecute(Ljava/lang/reflect/Method;)V

    const-string p1, "nativeExecuteForLong"

    new-array v1, p2, [Ljava/lang/Class;

    .line 35
    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v2, v1, v3

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v2, v1, v0

    invoke-virtual {p0, p1, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 36
    invoke-static {p1}, Lcom/ali/telescope/internal/plugins/threadio/SqliteConnectionMethodHook;->hookNativeExecuteForLong(Ljava/lang/reflect/Method;)V

    const-string p1, "nativeExecuteForString"

    new-array v1, p2, [Ljava/lang/Class;

    .line 37
    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v2, v1, v3

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v2, v1, v0

    invoke-virtual {p0, p1, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 38
    invoke-static {p1}, Lcom/ali/telescope/internal/plugins/threadio/SqliteConnectionMethodHook;->hookNativeExecuteForString(Ljava/lang/reflect/Method;)V

    const-string p1, "nativeExecuteForBlobFileDescriptor"

    new-array v1, p2, [Ljava/lang/Class;

    .line 39
    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v2, v1, v3

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v2, v1, v0

    invoke-virtual {p0, p1, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 40
    invoke-static {p1}, Lcom/ali/telescope/internal/plugins/threadio/SqliteConnectionMethodHook;->hookNativeExecuteForBlobFileDescriptor(Ljava/lang/reflect/Method;)V

    const-string p1, "nativeExecuteForChangedRowCount"

    new-array v1, p2, [Ljava/lang/Class;

    .line 41
    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v2, v1, v3

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v2, v1, v0

    invoke-virtual {p0, p1, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 42
    invoke-static {p1}, Lcom/ali/telescope/internal/plugins/threadio/SqliteConnectionMethodHook;->hookNativeExecuteForChangedRowCount(Ljava/lang/reflect/Method;)V

    const-string p1, "nativeExecuteForLastInsertedRowId"

    new-array v1, p2, [Ljava/lang/Class;

    .line 43
    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v2, v1, v3

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v2, v1, v0

    invoke-virtual {p0, p1, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 44
    invoke-static {p1}, Lcom/ali/telescope/internal/plugins/threadio/SqliteConnectionMethodHook;->hookNativeExecuteForLastInsertedRowId(Ljava/lang/reflect/Method;)V

    const-string p1, "nativeExecuteForCursorWindow"

    const/4 v1, 0x6

    new-array v1, v1, [Ljava/lang/Class;

    .line 45
    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v2, v1, v3

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v2, v1, v0

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    aput-object v2, v1, p2

    const/4 p2, 0x3

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v2, v1, p2

    const/4 p2, 0x4

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v2, v1, p2

    const/4 p2, 0x5

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v2, v1, p2

    invoke-virtual {p0, p1, v1}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p0

    .line 46
    invoke-static {p0}, Lcom/ali/telescope/internal/plugins/threadio/SqliteConnectionMethodHook;->hookNativeExecuteForCursorWindow(Ljava/lang/reflect/Method;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 52
    :cond_0
    :goto_0
    sput-boolean v0, Lcom/ali/telescope/internal/plugins/threadio/SqliteConnectionMethodHook;->Y:Z

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 50
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :goto_1
    return-void

    :catchall_1
    move-exception p0

    .line 52
    sput-boolean v0, Lcom/ali/telescope/internal/plugins/threadio/SqliteConnectionMethodHook;->Y:Z

    throw p0
.end method

.method private static native hookNativeExecute(Ljava/lang/reflect/Method;)V
.end method

.method private static native hookNativeExecuteForBlobFileDescriptor(Ljava/lang/reflect/Method;)V
.end method

.method private static native hookNativeExecuteForChangedRowCount(Ljava/lang/reflect/Method;)V
.end method

.method private static native hookNativeExecuteForCursorWindow(Ljava/lang/reflect/Method;)V
.end method

.method private static native hookNativeExecuteForLastInsertedRowId(Ljava/lang/reflect/Method;)V
.end method

.method private static native hookNativeExecuteForLong(Ljava/lang/reflect/Method;)V
.end method

.method private static native hookNativeExecuteForString(Ljava/lang/reflect/Method;)V
.end method

.method private static native init(IZILjava/lang/Class;Ljava/lang/reflect/Method;)V
.end method

.method private static isArt()Z
    .locals 2

    const-string v0, "java.vm.version"

    .line 73
    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "2"

    .line 74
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

.method public static isSupport()Z
    .locals 2

    .line 18
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x19

    if-gt v0, v1, :cond_0

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

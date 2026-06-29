.class public Lcom/taobao/monitor/b;
.super Ljava/lang/Object;
.source "ProcedureLauncher.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/taobao/monitor/b$a;
    }
.end annotation


# static fields
.field private static a:Z = false


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private static a(Ljava/lang/Object;Lcom/taobao/monitor/b$a;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lcom/taobao/monitor/b$a<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 100
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 101
    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    .line 105
    :cond_0
    invoke-interface {p1}, Lcom/taobao/monitor/b$a;->call()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method private static a(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 91
    instance-of v0, p0, Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 92
    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p0

    :cond_0
    return-object p1
.end method

.method public static a(Landroid/content/Context;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 30
    sget-boolean v0, Lcom/taobao/monitor/b;->a:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 31
    sput-boolean v0, Lcom/taobao/monitor/b;->a:Z

    .line 32
    invoke-static {}, Lcom/taobao/monitor/a;->a()Lcom/taobao/monitor/a;

    move-result-object v0

    .line 33
    invoke-virtual {v0, p0}, Lcom/taobao/monitor/a;->a(Landroid/content/Context;)Lcom/taobao/monitor/a;

    .line 34
    invoke-static {p0, p1}, Lcom/taobao/monitor/b;->b(Landroid/content/Context;Ljava/util/Map;)V

    .line 35
    sget-object p0, Lcom/taobao/monitor/procedure/ProcedureManagerProxy;->PROXY:Lcom/taobao/monitor/procedure/ProcedureManagerProxy;

    sget-object p1, Lcom/taobao/monitor/a;->a:Lcom/taobao/monitor/procedure/ProcedureManager;

    invoke-virtual {p0, p1}, Lcom/taobao/monitor/procedure/ProcedureManagerProxy;->setReal(Lcom/taobao/monitor/procedure/IProcedureManager;)Lcom/taobao/monitor/procedure/ProcedureManagerProxy;

    .line 36
    sget-object p0, Lcom/taobao/monitor/procedure/ProcedureFactoryProxy;->PROXY:Lcom/taobao/monitor/procedure/ProcedureFactoryProxy;

    sget-object p1, Lcom/taobao/monitor/a;->a:Lcom/taobao/monitor/procedure/ProcedureFactory;

    invoke-virtual {p0, p1}, Lcom/taobao/monitor/procedure/ProcedureFactoryProxy;->setReal(Lcom/taobao/monitor/procedure/IProcedureFactory;)Lcom/taobao/monitor/procedure/ProcedureFactoryProxy;

    :cond_0
    return-void
.end method

.method private static a()[Ljava/lang/String;
    .locals 7

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_0
    const-string v3, "android.os.SystemProperties"

    .line 113
    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "get"

    new-array v5, v0, [Ljava/lang/Class;

    const-class v6, Ljava/lang/String;

    aput-object v6, v5, v1

    invoke-virtual {v3, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v4, v0, [Ljava/lang/Object;

    const-string v5, "ro.yunos.version"

    aput-object v5, v4, v1

    .line 114
    invoke-virtual {v3, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    new-array v5, v0, [Ljava/lang/Object;

    const-string v6, "java.vm.name"

    aput-object v6, v5, v1

    .line 115
    invoke-virtual {v3, v2, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-object v2, v3

    goto :goto_1

    :catch_0
    move-exception v3

    goto :goto_0

    :catch_1
    move-exception v3

    move-object v4, v2

    .line 117
    :goto_0
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/String;

    aput-object v4, v3, v1

    aput-object v2, v3, v0

    return-object v3
.end method

.method private static b(Landroid/content/Context;Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 44
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/taobao/monitor/procedure/Header;->appId:Ljava/lang/String;

    const-string p0, "onlineAppKey"

    .line 45
    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    const-string v0, "12278902"

    invoke-static {p0, v0}, Lcom/taobao/monitor/b;->a(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/taobao/monitor/procedure/Header;->appKey:Ljava/lang/String;

    const-string p0, "appBuild"

    .line 46
    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    const-string v0, ""

    invoke-static {p0, v0}, Lcom/taobao/monitor/b;->a(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/taobao/monitor/procedure/Header;->appBuild:Ljava/lang/String;

    const-string p0, "appVersion"

    .line 48
    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    new-instance v1, Lcom/taobao/monitor/b$1;

    invoke-direct {v1}, Lcom/taobao/monitor/b$1;-><init>()V

    invoke-static {p0, v1}, Lcom/taobao/monitor/b;->a(Ljava/lang/Object;Lcom/taobao/monitor/b$a;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/taobao/monitor/procedure/Header;->appVersion:Ljava/lang/String;

    const-string p0, "appPatch"

    .line 64
    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0, v0}, Lcom/taobao/monitor/b;->a(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/taobao/monitor/procedure/Header;->appPatch:Ljava/lang/String;

    const-string p0, "channel"

    .line 65
    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0, v0}, Lcom/taobao/monitor/b;->a(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/taobao/monitor/procedure/Header;->channel:Ljava/lang/String;

    const-string p0, "deviceId"

    .line 66
    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0, v0}, Lcom/taobao/monitor/b;->a(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/taobao/monitor/procedure/Header;->utdid:Ljava/lang/String;

    .line 67
    sget-object p0, Landroid/os/Build;->BRAND:Ljava/lang/String;

    sput-object p0, Lcom/taobao/monitor/procedure/Header;->brand:Ljava/lang/String;

    .line 68
    sget-object p0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    sput-object p0, Lcom/taobao/monitor/procedure/Header;->deviceModel:Ljava/lang/String;

    .line 70
    invoke-static {}, Lcom/taobao/monitor/b;->a()[Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    .line 71
    aget-object v2, p0, v1

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 72
    aget-object v1, p0, v1

    sput-object v1, Lcom/taobao/monitor/procedure/Header;->osVersion:Ljava/lang/String;

    const/4 v1, 0x1

    .line 73
    aget-object p0, p0, v1

    sput-object p0, Lcom/taobao/monitor/procedure/Header;->os:Ljava/lang/String;

    goto :goto_0

    .line 75
    :cond_0
    sget-object p0, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    sput-object p0, Lcom/taobao/monitor/procedure/Header;->osVersion:Ljava/lang/String;

    const-string p0, "android"

    .line 76
    sput-object p0, Lcom/taobao/monitor/procedure/Header;->os:Ljava/lang/String;

    :goto_0
    const-string p0, "process"

    .line 79
    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    new-instance v1, Lcom/taobao/monitor/b$2;

    invoke-direct {v1}, Lcom/taobao/monitor/b$2;-><init>()V

    invoke-static {p0, v1}, Lcom/taobao/monitor/b;->a(Ljava/lang/Object;Lcom/taobao/monitor/b$a;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/taobao/monitor/procedure/Header;->processName:Ljava/lang/String;

    .line 86
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/taobao/monitor/procedure/Header;->session:Ljava/lang/String;

    const-string p0, "ttid"

    .line 87
    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0, v0}, Lcom/taobao/monitor/b;->a(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/taobao/monitor/procedure/Header;->ttid:Ljava/lang/String;

    return-void
.end method

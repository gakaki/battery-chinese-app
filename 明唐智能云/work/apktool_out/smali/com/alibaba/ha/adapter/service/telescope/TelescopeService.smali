.class public Lcom/alibaba/ha/adapter/service/telescope/TelescopeService;
.super Ljava/lang/Object;
.source "TelescopeService.java"


# static fields
.field public static isValid:Z = false

.field public static mAnetworkEnd:Ljava/lang/reflect/Method;

.field public static mAnetworkStart:Ljava/lang/reflect/Method;

.field public static sIsInTaobao:Z

.field public static sSdCardEnable:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    const-string v0, "com.ali.telescope.api.Telescope"

    const/4 v1, 0x1

    .line 25
    :try_start_0
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 26
    sput-boolean v1, Lcom/alibaba/ha/adapter/service/telescope/TelescopeService;->isValid:Z
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    .line 28
    sput-boolean v0, Lcom/alibaba/ha/adapter/service/telescope/TelescopeService;->isValid:Z

    :goto_0
    const/4 v0, 0x0

    .line 33
    sput-object v0, Lcom/alibaba/ha/adapter/service/telescope/TelescopeService;->mAnetworkStart:Ljava/lang/reflect/Method;

    .line 34
    sput-object v0, Lcom/alibaba/ha/adapter/service/telescope/TelescopeService;->mAnetworkEnd:Ljava/lang/reflect/Method;

    .line 35
    sput-boolean v1, Lcom/alibaba/ha/adapter/service/telescope/TelescopeService;->sIsInTaobao:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addBootActivityName(Ljava/lang/String;)V
    .locals 1

    .line 62
    sget-object v0, Lcom/ali/telescope/data/AppConfig;->bootActivityNameList:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static addOnAccurateBootListener(Lcom/ali/telescope/interfaces/OnAccurateBootListener;)V
    .locals 1

    .line 70
    sget-boolean v0, Lcom/alibaba/ha/adapter/service/telescope/TelescopeService;->isValid:Z

    if-nez v0, :cond_0

    return-void

    .line 74
    :cond_0
    invoke-static {p0}, Lcom/ali/telescope/api/Telescope;->addOnAccurateBootListener(Lcom/ali/telescope/interfaces/OnAccurateBootListener;)V

    return-void
.end method

.method public static addTelescopeDataListener(Lcom/ali/telescope/interfaces/TelescopeEventData;)V
    .locals 1

    .line 94
    sget-boolean v0, Lcom/alibaba/ha/adapter/service/telescope/TelescopeService;->isValid:Z

    if-nez v0, :cond_0

    return-void

    .line 98
    :cond_0
    invoke-static {p0}, Lcom/ali/telescope/api/Telescope;->addTelescopeEventDataListener(Lcom/ali/telescope/interfaces/TelescopeEventData;)V

    return-void
.end method

.method public static addTelescopeErrorReporter(Lcom/ali/telescope/interfaces/TelescopeErrReporter;)V
    .locals 1

    .line 82
    sget-boolean v0, Lcom/alibaba/ha/adapter/service/telescope/TelescopeService;->isValid:Z

    if-nez v0, :cond_0

    return-void

    .line 86
    :cond_0
    invoke-static {p0}, Lcom/ali/telescope/api/Telescope;->addTelescopeErrorReporter(Lcom/ali/telescope/interfaces/TelescopeErrReporter;)V

    return-void
.end method

.method public static setBootPath([Ljava/lang/String;J)V
    .locals 3

    .line 40
    sget-boolean p1, Lcom/alibaba/ha/adapter/service/telescope/TelescopeService;->isValid:Z

    if-nez p1, :cond_0

    return-void

    :cond_0
    if-eqz p0, :cond_2

    .line 45
    array-length p1, p0

    const/4 p2, 0x0

    :goto_0
    if-ge p2, p1, :cond_2

    aget-object v0, p0, p2

    const-string v1, "\\."

    .line 46
    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 47
    array-length v1, v0

    const/4 v2, 0x1

    if-le v1, v2, :cond_1

    add-int/lit8 v1, v1, -0x1

    .line 49
    aget-object v0, v0, v1

    invoke-static {v0}, Lcom/alibaba/ha/adapter/service/telescope/TelescopeService;->addBootActivityName(Ljava/lang/String;)V

    :cond_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

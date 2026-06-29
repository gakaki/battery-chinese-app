.class public Lcom/tencent/map/geolocation/TencentLocationManagerOptions;
.super Ljava/lang/Object;
.source "TML"


# static fields
.field public static a:Z = true

.field public static b:Ljava/lang/String; = ""

.field public static c:Ljava/lang/String; = ""

.field public static d:Z = false

.field public static e:Landroid/os/Bundle;

.field public static isForeground:Z

.field public static startCoreLog:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    sput-object v0, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->e:Landroid/os/Bundle;

    const/4 v0, 0x1

    .line 2
    sput-boolean v0, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->isForeground:Z

    const/4 v0, 0x0

    .line 3
    sput-boolean v0, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->startCoreLog:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getExtraDataForKey(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1
    const-string v0, "isBaGun"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "false"

    if-eqz v1, :cond_0

    .line 2
    sget-object p0, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->e:Landroid/os/Bundle;

    invoke-virtual {p0, v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 3
    :cond_0
    const-string v0, "disableNmeaListener"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 4
    sget-object p0, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->e:Landroid/os/Bundle;

    invoke-virtual {p0, v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 5
    :cond_1
    const-string v0, "disableStatusListener"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 6
    sget-object p0, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->e:Landroid/os/Bundle;

    invoke-virtual {p0, v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    const-string p0, ""

    return-object p0
.end method

.method public static getExtraKey()Ljava/lang/String;
    .locals 1

    .line 1
    sget-object v0, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->c:Ljava/lang/String;

    return-object v0
.end method

.method public static getKey()Ljava/lang/String;
    .locals 1

    .line 1
    sget-object v0, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->b:Ljava/lang/String;

    return-object v0
.end method

.method public static isLoadLibraryEnabled()Z
    .locals 1

    .line 1
    sget-boolean v0, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->a:Z

    return v0
.end method

.method public static isUploadGpsForNavi()Z
    .locals 1

    .line 1
    sget-boolean v0, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->d:Z

    return v0
.end method

.method public static setDebuggable(Z)V
    .locals 0

    .line 1
    sput-boolean p0, Lc/t/m/g/f8;->a:Z

    return-void
.end method

.method public static setExtraData(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 1
    const-string v0, "isBaGun"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "disableStatusListener"

    const-string v3, "disableNmeaListener"

    if-eqz v1, :cond_0

    .line 2
    sget-object p0, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->e:Landroid/os/Bundle;

    invoke-virtual {p0, v0, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 4
    sget-object p0, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->e:Landroid/os/Bundle;

    invoke-virtual {p0, v3, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    sget-object p0, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->e:Landroid/os/Bundle;

    invoke-virtual {p0, v2, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    const-string v0, "totalLogFilesMaxSize"

    .line 6
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 7
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    const/high16 p1, 0xa00000

    if-lt p0, p1, :cond_6

    .line 9
    sput p0, Lc/t/m/g/o7;->i:I

    return-void

    :cond_1
    const-string v0, "foreground"

    .line 11
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 12
    invoke-static {p1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    sput-boolean p0, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->isForeground:Z

    return-void

    :cond_2
    const-string v0, "startCoreLog"

    .line 13
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 14
    invoke-static {p1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    .line 15
    sput-boolean p0, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->startCoreLog:Z

    if-eqz p0, :cond_3

    .line 17
    invoke-static {}, Lc/t/m/g/l5;->k()Lc/t/m/g/l5;

    move-result-object p0

    invoke-virtual {p0}, Lc/t/m/g/y1;->e()I

    return-void

    .line 19
    :cond_3
    invoke-static {}, Lc/t/m/g/l5;->k()Lc/t/m/g/l5;

    move-result-object p0

    invoke-virtual {p0}, Lc/t/m/g/k3;->c()V

    return-void

    .line 21
    :cond_4
    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 22
    sget-object p0, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->e:Landroid/os/Bundle;

    invoke-virtual {p0, v3, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 23
    :cond_5
    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6

    .line 24
    sget-object p0, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->e:Landroid/os/Bundle;

    invoke-virtual {p0, v2, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    return-void
.end method

.method public static setExtraKey(Ljava/lang/String;)Z
    .locals 1

    .line 1
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 4
    :cond_0
    sput-object p0, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->c:Ljava/lang/String;

    const/4 p0, 0x1

    return p0
.end method

.method public static setKey(Ljava/lang/String;)Z
    .locals 1

    .line 1
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 4
    :cond_0
    sput-object p0, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->b:Ljava/lang/String;

    const/4 p0, 0x1

    return p0
.end method

.method public static setLoadLibraryEnabled(Z)V
    .locals 0

    .line 1
    sput-boolean p0, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->a:Z

    return-void
.end method

.method public static setUploadGpsForNavi(Z)V
    .locals 0

    .line 1
    sput-boolean p0, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->d:Z

    return-void
.end method

.method public static starRtkLog(Z)V
    .locals 0

    .line 1
    invoke-static {p0}, Lc/t/m/g/f8;->a(Z)V

    return-void
.end method

.class public Luts/sdk/modules/DCloudUniGetLocationTencentUni1/UniLocationTencentProviderImpl;
.super Ljava/lang/Object;
.source "index.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0004\n\u0002\u0008\u0003\u0008\u0016\u0018\u00002\u00020\u0001B\t\u0008\u0016\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0008\u0010\u0006\u001a\u00020\u0007H\u0002J\u0010\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bH\u0002J\u0010\u0010\u000c\u001a\u00020\t2\u0006\u0010\r\u001a\u00020\u0005H\u0016R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000e"
    }
    d2 = {
        "Luts/sdk/modules/DCloudUniGetLocationTencentUni1/UniLocationTencentProviderImpl;",
        "",
        "<init>",
        "()V",
        "locationOptions",
        "Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptions;",
        "checkHasIntegration",
        "",
        "failedAction",
        "",
        "errCode",
        "",
        "getLocation",
        "options",
        "uni-getLocation-tencent-uni1_release"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private locationOptions:Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptions;


# direct methods
.method public static synthetic $r8$lambda$H8bGvqOMgRDLpM8S30IPeZOf4Ik(Luts/sdk/modules/DCloudUniGetLocationTencentUni1/UniLocationTencentProviderImpl;ZLio/dcloud/uts/UTSArray;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/UniLocationTencentProviderImpl;->getLocation$lambda$1(Luts/sdk/modules/DCloudUniGetLocationTencentUni1/UniLocationTencentProviderImpl;ZLio/dcloud/uts/UTSArray;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$e5K0kRj8XqZWFJphtvwxVGASma4(Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptions;ZLio/dcloud/uts/UTSArray;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/UniLocationTencentProviderImpl;->getLocation$lambda$0(Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptions;ZLio/dcloud/uts/UTSArray;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>()V
    .locals 0

    .line 168
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final checkHasIntegration()Z
    .locals 1

    .line 132
    :try_start_0
    const-string v0, "com.tencent.map.geolocation.TencentLocationListener"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x1

    return v0

    :catchall_0
    const/4 v0, 0x0

    return v0
.end method

.method private final failedAction(Ljava/lang/Number;)V
    .locals 1

    .line 143
    new-instance v0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationFailImpl;

    invoke-direct {v0, p1}, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationFailImpl;-><init>(Ljava/lang/Number;)V

    .line 144
    iget-object p1, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/UniLocationTencentProviderImpl;->locationOptions:Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptions;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptions;->getFail()Lkotlin/jvm/functions/Function1;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-interface {p1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 145
    :cond_0
    iget-object p1, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/UniLocationTencentProviderImpl;->locationOptions:Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptions;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptions;->getComplete()Lkotlin/jvm/functions/Function1;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-interface {p1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-void
.end method

.method private static final getLocation$lambda$0(Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptions;ZLio/dcloud/uts/UTSArray;)Lkotlin/Unit;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptions;",
            "Z",
            "Lio/dcloud/uts/UTSArray<",
            "Ljava/lang/String;",
            ">;)",
            "Lkotlin/Unit;"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 159
    invoke-static {p0}, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/IndexKt;->getLocationImpl(Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptions;)V

    .line 161
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final getLocation$lambda$1(Luts/sdk/modules/DCloudUniGetLocationTencentUni1/UniLocationTencentProviderImpl;ZLio/dcloud/uts/UTSArray;)Lkotlin/Unit;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Luts/sdk/modules/DCloudUniGetLocationTencentUni1/UniLocationTencentProviderImpl;",
            "Z",
            "Lio/dcloud/uts/UTSArray<",
            "Ljava/lang/String;",
            ">;)",
            "Lkotlin/Unit;"
        }
    .end annotation

    const/4 p1, 0x1

    .line 163
    new-array p1, p1, [Ljava/lang/Object;

    const-string p2, "\u7528\u6237\u62d2\u7edd\u4e86\u90e8\u5206\u6743\u9650:"

    const/4 v0, 0x0

    aput-object p2, p1, v0

    invoke-static {p1}, Lio/dcloud/uts/console;->log([Ljava/lang/Object;)V

    const p1, 0x16f945

    .line 164
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-direct {p0, p1}, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/UniLocationTencentProviderImpl;->failedAction(Ljava/lang/Number;)V

    .line 165
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public getLocation(Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptions;)V
    .locals 9

    const-string v0, "options"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 148
    iput-object p1, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/UniLocationTencentProviderImpl;->locationOptions:Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptions;

    .line 149
    invoke-static {}, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/IndexKt;->checkLocationConfig()Z

    move-result v0

    if-nez v0, :cond_0

    const p1, 0x16f945

    .line 150
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-direct {p0, p1}, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/UniLocationTencentProviderImpl;->failedAction(Ljava/lang/Number;)V

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 153
    invoke-static {v0}, Lcom/tencent/map/geolocation/TencentLocationManager;->setUserAgreePrivacy(Z)V

    .line 155
    const-string v0, "android.permission.ACCESS_FINE_LOCATION"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 154
    invoke-static {v0}, Lio/dcloud/uts/UTSArrayKt;->_uA([Ljava/lang/Object;)Lio/dcloud/uts/UTSArray;

    move-result-object v3

    .line 157
    sget-object v1, Lio/dcloud/uts/UTSAndroid;->INSTANCE:Lio/dcloud/uts/UTSAndroid;

    sget-object v0, Lio/dcloud/uts/UTSAndroid;->INSTANCE:Lio/dcloud/uts/UTSAndroid;

    invoke-virtual {v0}, Lio/dcloud/uts/UTSAndroid;->getUniActivity()Landroid/app/Activity;

    move-result-object v2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    new-instance v4, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/UniLocationTencentProviderImpl$$ExternalSyntheticLambda0;

    invoke-direct {v4, p1}, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/UniLocationTencentProviderImpl$$ExternalSyntheticLambda0;-><init>(Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptions;)V

    new-instance v5, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/UniLocationTencentProviderImpl$$ExternalSyntheticLambda1;

    invoke-direct {v5, p0}, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/UniLocationTencentProviderImpl$$ExternalSyntheticLambda1;-><init>(Luts/sdk/modules/DCloudUniGetLocationTencentUni1/UniLocationTencentProviderImpl;)V

    const/16 v7, 0x10

    const/4 v8, 0x0

    const/4 v6, 0x0

    invoke-static/range {v1 .. v8}, Lio/dcloud/uts/UTSAndroid;->requestSystemPermission$default(Lio/dcloud/uts/UTSAndroid;Landroid/app/Activity;Lio/dcloud/uts/UTSArray;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;ZILjava/lang/Object;)V

    return-void
.end method

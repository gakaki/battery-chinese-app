.class public Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationSuccess;
.super Lio/dcloud/uts/UTSObject;
.source "index.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0004\n\u0002\u0008\u0007\n\u0002\u0010\u000e\n\u0002\u0008\u0017\u0008\u0016\u0018\u00002\u00020\u0001BK\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0006\u0010\u0008\u001a\u00020\u0003\u0012\u0006\u0010\t\u001a\u00020\u0003\u0012\n\u0008\u0002\u0010\n\u001a\u0004\u0018\u00010\u000b\u00a2\u0006\u0004\u0008\u000c\u0010\rR\u001e\u0010\u0002\u001a\u00020\u00038\u0016@\u0016X\u0097\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\"\u0004\u0008\u0010\u0010\u0011R\u001e\u0010\u0004\u001a\u00020\u00038\u0016@\u0016X\u0097\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0012\u0010\u000f\"\u0004\u0008\u0013\u0010\u0011R\u001e\u0010\u0005\u001a\u00020\u00038\u0016@\u0016X\u0097\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0014\u0010\u000f\"\u0004\u0008\u0015\u0010\u0011R\u001e\u0010\u0006\u001a\u00020\u00038\u0016@\u0016X\u0097\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0016\u0010\u000f\"\u0004\u0008\u0017\u0010\u0011R\u001e\u0010\u0007\u001a\u00020\u00038\u0016@\u0016X\u0097\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0018\u0010\u000f\"\u0004\u0008\u0019\u0010\u0011R\u001e\u0010\u0008\u001a\u00020\u00038\u0016@\u0016X\u0097\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001a\u0010\u000f\"\u0004\u0008\u001b\u0010\u0011R\u001e\u0010\t\u001a\u00020\u00038\u0016@\u0016X\u0097\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001c\u0010\u000f\"\u0004\u0008\u001d\u0010\u0011R\u001c\u0010\n\u001a\u0004\u0018\u00010\u000bX\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001e\u0010\u001f\"\u0004\u0008 \u0010!\u00a8\u0006\""
    }
    d2 = {
        "Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationSuccess;",
        "Lio/dcloud/uts/UTSObject;",
        "latitude",
        "",
        "longitude",
        "speed",
        "accuracy",
        "altitude",
        "verticalAccuracy",
        "horizontalAccuracy",
        "address",
        "",
        "<init>",
        "(Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/String;)V",
        "getLatitude",
        "()Ljava/lang/Number;",
        "setLatitude",
        "(Ljava/lang/Number;)V",
        "getLongitude",
        "setLongitude",
        "getSpeed",
        "setSpeed",
        "getAccuracy",
        "setAccuracy",
        "getAltitude",
        "setAltitude",
        "getVerticalAccuracy",
        "setVerticalAccuracy",
        "getHorizontalAccuracy",
        "setHorizontalAccuracy",
        "getAddress",
        "()Ljava/lang/String;",
        "setAddress",
        "(Ljava/lang/String;)V",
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
.field private accuracy:Ljava/lang/Number;
    .annotation runtime Lio/dcloud/uts/JsonNotNull;
    .end annotation
.end field

.field private address:Ljava/lang/String;

.field private altitude:Ljava/lang/Number;
    .annotation runtime Lio/dcloud/uts/JsonNotNull;
    .end annotation
.end field

.field private horizontalAccuracy:Ljava/lang/Number;
    .annotation runtime Lio/dcloud/uts/JsonNotNull;
    .end annotation
.end field

.field private latitude:Ljava/lang/Number;
    .annotation runtime Lio/dcloud/uts/JsonNotNull;
    .end annotation
.end field

.field private longitude:Ljava/lang/Number;
    .annotation runtime Lio/dcloud/uts/JsonNotNull;
    .end annotation
.end field

.field private speed:Ljava/lang/Number;
    .annotation runtime Lio/dcloud/uts/JsonNotNull;
    .end annotation
.end field

.field private verticalAccuracy:Ljava/lang/Number;
    .annotation runtime Lio/dcloud/uts/JsonNotNull;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/String;)V
    .locals 1

    const-string v0, "latitude"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "longitude"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "speed"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "accuracy"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "altitude"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "verticalAccuracy"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "horizontalAccuracy"

    invoke-static {p7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 44
    invoke-direct {p0}, Lio/dcloud/uts/UTSObject;-><init>()V

    .line 29
    iput-object p1, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationSuccess;->latitude:Ljava/lang/Number;

    .line 31
    iput-object p2, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationSuccess;->longitude:Ljava/lang/Number;

    .line 33
    iput-object p3, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationSuccess;->speed:Ljava/lang/Number;

    .line 35
    iput-object p4, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationSuccess;->accuracy:Ljava/lang/Number;

    .line 37
    iput-object p5, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationSuccess;->altitude:Ljava/lang/Number;

    .line 39
    iput-object p6, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationSuccess;->verticalAccuracy:Ljava/lang/Number;

    .line 41
    iput-object p7, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationSuccess;->horizontalAccuracy:Ljava/lang/Number;

    .line 43
    iput-object p8, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationSuccess;->address:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 10

    move/from16 v0, p9

    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    move-object v9, v0

    goto :goto_0

    :cond_0
    move-object/from16 v9, p8

    :goto_0
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    .line 28
    invoke-direct/range {v1 .. v9}, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationSuccess;-><init>(Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/Number;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getAccuracy()Ljava/lang/Number;
    .locals 1

    .line 35
    iget-object v0, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationSuccess;->accuracy:Ljava/lang/Number;

    return-object v0
.end method

.method public getAddress()Ljava/lang/String;
    .locals 1

    .line 43
    iget-object v0, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationSuccess;->address:Ljava/lang/String;

    return-object v0
.end method

.method public getAltitude()Ljava/lang/Number;
    .locals 1

    .line 37
    iget-object v0, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationSuccess;->altitude:Ljava/lang/Number;

    return-object v0
.end method

.method public getHorizontalAccuracy()Ljava/lang/Number;
    .locals 1

    .line 41
    iget-object v0, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationSuccess;->horizontalAccuracy:Ljava/lang/Number;

    return-object v0
.end method

.method public getLatitude()Ljava/lang/Number;
    .locals 1

    .line 29
    iget-object v0, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationSuccess;->latitude:Ljava/lang/Number;

    return-object v0
.end method

.method public getLongitude()Ljava/lang/Number;
    .locals 1

    .line 31
    iget-object v0, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationSuccess;->longitude:Ljava/lang/Number;

    return-object v0
.end method

.method public getSpeed()Ljava/lang/Number;
    .locals 1

    .line 33
    iget-object v0, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationSuccess;->speed:Ljava/lang/Number;

    return-object v0
.end method

.method public getVerticalAccuracy()Ljava/lang/Number;
    .locals 1

    .line 39
    iget-object v0, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationSuccess;->verticalAccuracy:Ljava/lang/Number;

    return-object v0
.end method

.method public setAccuracy(Ljava/lang/Number;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 35
    iput-object p1, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationSuccess;->accuracy:Ljava/lang/Number;

    return-void
.end method

.method public setAddress(Ljava/lang/String;)V
    .locals 0

    .line 43
    iput-object p1, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationSuccess;->address:Ljava/lang/String;

    return-void
.end method

.method public setAltitude(Ljava/lang/Number;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 37
    iput-object p1, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationSuccess;->altitude:Ljava/lang/Number;

    return-void
.end method

.method public setHorizontalAccuracy(Ljava/lang/Number;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 41
    iput-object p1, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationSuccess;->horizontalAccuracy:Ljava/lang/Number;

    return-void
.end method

.method public setLatitude(Ljava/lang/Number;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    iput-object p1, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationSuccess;->latitude:Ljava/lang/Number;

    return-void
.end method

.method public setLongitude(Ljava/lang/Number;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 31
    iput-object p1, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationSuccess;->longitude:Ljava/lang/Number;

    return-void
.end method

.method public setSpeed(Ljava/lang/Number;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 33
    iput-object p1, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationSuccess;->speed:Ljava/lang/Number;

    return-void
.end method

.method public setVerticalAccuracy(Ljava/lang/Number;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 39
    iput-object p1, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationSuccess;->verticalAccuracy:Ljava/lang/Number;

    return-void
.end method

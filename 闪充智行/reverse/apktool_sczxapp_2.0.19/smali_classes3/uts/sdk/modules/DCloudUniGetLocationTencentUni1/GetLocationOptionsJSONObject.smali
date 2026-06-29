.class public Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptionsJSONObject;
.super Lio/dcloud/uts/UTSJSONObject;
.source "index.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\t\n\u0002\u0010\u0004\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u000b\u0008\u0016\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u001c\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\"\u0004\u0008\u0008\u0010\tR\u001e\u0010\n\u001a\u0004\u0018\u00010\u000bX\u0096\u000e\u00a2\u0006\u0010\n\u0002\u0010\u0010\u001a\u0004\u0008\u000c\u0010\r\"\u0004\u0008\u000e\u0010\u000fR\u001e\u0010\u0011\u001a\u0004\u0018\u00010\u000bX\u0096\u000e\u00a2\u0006\u0010\n\u0002\u0010\u0010\u001a\u0004\u0008\u0012\u0010\r\"\u0004\u0008\u0013\u0010\u000fR\u001c\u0010\u0014\u001a\u0004\u0018\u00010\u0015X\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017\"\u0004\u0008\u0018\u0010\u0019R\u001e\u0010\u001a\u001a\u0004\u0018\u00010\u000bX\u0096\u000e\u00a2\u0006\u0010\n\u0002\u0010\u0010\u001a\u0004\u0008\u001a\u0010\r\"\u0004\u0008\u001b\u0010\u000fR\u001c\u0010\u001c\u001a\u0004\u0018\u00010\u001dX\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001e\u0010\u001f\"\u0004\u0008 \u0010!R\u001c\u0010\"\u001a\u0004\u0018\u00010\u001dX\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008#\u0010\u001f\"\u0004\u0008$\u0010!R\u001c\u0010%\u001a\u0004\u0018\u00010\u001dX\u0096\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008&\u0010\u001f\"\u0004\u0008\'\u0010!\u00a8\u0006("
    }
    d2 = {
        "Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptionsJSONObject;",
        "Lio/dcloud/uts/UTSJSONObject;",
        "<init>",
        "()V",
        "type",
        "",
        "getType",
        "()Ljava/lang/String;",
        "setType",
        "(Ljava/lang/String;)V",
        "altitude",
        "",
        "getAltitude",
        "()Ljava/lang/Boolean;",
        "setAltitude",
        "(Ljava/lang/Boolean;)V",
        "Ljava/lang/Boolean;",
        "geocode",
        "getGeocode",
        "setGeocode",
        "highAccuracyExpireTime",
        "",
        "getHighAccuracyExpireTime",
        "()Ljava/lang/Number;",
        "setHighAccuracyExpireTime",
        "(Ljava/lang/Number;)V",
        "isHighAccuracy",
        "setHighAccuracy",
        "success",
        "Lio/dcloud/uts/UTSCallback;",
        "getSuccess",
        "()Lio/dcloud/uts/UTSCallback;",
        "setSuccess",
        "(Lio/dcloud/uts/UTSCallback;)V",
        "fail",
        "getFail",
        "setFail",
        "complete",
        "getComplete",
        "setComplete",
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
.field private altitude:Ljava/lang/Boolean;

.field private complete:Lio/dcloud/uts/UTSCallback;

.field private fail:Lio/dcloud/uts/UTSCallback;

.field private geocode:Ljava/lang/Boolean;

.field private highAccuracyExpireTime:Ljava/lang/Number;

.field private isHighAccuracy:Ljava/lang/Boolean;

.field private success:Lio/dcloud/uts/UTSCallback;

.field private type:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 236
    invoke-direct {p0}, Lio/dcloud/uts/UTSJSONObject;-><init>()V

    return-void
.end method


# virtual methods
.method public getAltitude()Ljava/lang/Boolean;
    .locals 1

    .line 238
    iget-object v0, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptionsJSONObject;->altitude:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getComplete()Lio/dcloud/uts/UTSCallback;
    .locals 1

    .line 244
    iget-object v0, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptionsJSONObject;->complete:Lio/dcloud/uts/UTSCallback;

    return-object v0
.end method

.method public getFail()Lio/dcloud/uts/UTSCallback;
    .locals 1

    .line 243
    iget-object v0, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptionsJSONObject;->fail:Lio/dcloud/uts/UTSCallback;

    return-object v0
.end method

.method public getGeocode()Ljava/lang/Boolean;
    .locals 1

    .line 239
    iget-object v0, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptionsJSONObject;->geocode:Ljava/lang/Boolean;

    return-object v0
.end method

.method public getHighAccuracyExpireTime()Ljava/lang/Number;
    .locals 1

    .line 240
    iget-object v0, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptionsJSONObject;->highAccuracyExpireTime:Ljava/lang/Number;

    return-object v0
.end method

.method public getSuccess()Lio/dcloud/uts/UTSCallback;
    .locals 1

    .line 242
    iget-object v0, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptionsJSONObject;->success:Lio/dcloud/uts/UTSCallback;

    return-object v0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    .line 237
    iget-object v0, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptionsJSONObject;->type:Ljava/lang/String;

    return-object v0
.end method

.method public isHighAccuracy()Ljava/lang/Boolean;
    .locals 1

    .line 241
    iget-object v0, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptionsJSONObject;->isHighAccuracy:Ljava/lang/Boolean;

    return-object v0
.end method

.method public setAltitude(Ljava/lang/Boolean;)V
    .locals 0

    .line 238
    iput-object p1, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptionsJSONObject;->altitude:Ljava/lang/Boolean;

    return-void
.end method

.method public setComplete(Lio/dcloud/uts/UTSCallback;)V
    .locals 0

    .line 244
    iput-object p1, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptionsJSONObject;->complete:Lio/dcloud/uts/UTSCallback;

    return-void
.end method

.method public setFail(Lio/dcloud/uts/UTSCallback;)V
    .locals 0

    .line 243
    iput-object p1, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptionsJSONObject;->fail:Lio/dcloud/uts/UTSCallback;

    return-void
.end method

.method public setGeocode(Ljava/lang/Boolean;)V
    .locals 0

    .line 239
    iput-object p1, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptionsJSONObject;->geocode:Ljava/lang/Boolean;

    return-void
.end method

.method public setHighAccuracy(Ljava/lang/Boolean;)V
    .locals 0

    .line 241
    iput-object p1, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptionsJSONObject;->isHighAccuracy:Ljava/lang/Boolean;

    return-void
.end method

.method public setHighAccuracyExpireTime(Ljava/lang/Number;)V
    .locals 0

    .line 240
    iput-object p1, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptionsJSONObject;->highAccuracyExpireTime:Ljava/lang/Number;

    return-void
.end method

.method public setSuccess(Lio/dcloud/uts/UTSCallback;)V
    .locals 0

    .line 242
    iput-object p1, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptionsJSONObject;->success:Lio/dcloud/uts/UTSCallback;

    return-void
.end method

.method public setType(Ljava/lang/String;)V
    .locals 0

    .line 237
    iput-object p1, p0, Luts/sdk/modules/DCloudUniGetLocationTencentUni1/GetLocationOptionsJSONObject;->type:Ljava/lang/String;

    return-void
.end method

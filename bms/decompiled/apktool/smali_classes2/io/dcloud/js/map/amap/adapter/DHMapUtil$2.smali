.class Lio/dcloud/js/map/amap/adapter/DHMapUtil$2;
.super Ljava/lang/Object;
.source "DHMapUtil.java"

# interfaces
.implements Lcom/amap/api/services/geocoder/GeocodeSearch$OnGeocodeSearchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/js/map/amap/adapter/DHMapUtil;->reverseGeocode(Lio/dcloud/common/DHInterface/IWebview;Lio/dcloud/js/map/amap/adapter/MapPoint;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$callBackId:Ljava/lang/String;

.field final synthetic val$coordType:Ljava/lang/String;

.field final synthetic val$point:Lio/dcloud/js/map/amap/adapter/MapPoint;

.field final synthetic val$webview:Lio/dcloud/common/DHInterface/IWebview;


# direct methods
.method constructor <init>(Lio/dcloud/js/map/amap/adapter/MapPoint;Ljava/lang/String;Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            "val$point",
            "val$coordType",
            "val$webview",
            "val$callBackId"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapUtil$2;->val$point:Lio/dcloud/js/map/amap/adapter/MapPoint;

    iput-object p2, p0, Lio/dcloud/js/map/amap/adapter/DHMapUtil$2;->val$coordType:Ljava/lang/String;

    iput-object p3, p0, Lio/dcloud/js/map/amap/adapter/DHMapUtil$2;->val$webview:Lio/dcloud/common/DHInterface/IWebview;

    iput-object p4, p0, Lio/dcloud/js/map/amap/adapter/DHMapUtil$2;->val$callBackId:Ljava/lang/String;

    .line 136
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGeocodeSearched(Lcom/amap/api/services/geocoder/GeocodeResult;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "arg0",
            "arg1"
        }
    .end annotation

    return-void
.end method

.method public onRegeocodeSearched(Lcom/amap/api/services/geocoder/RegeocodeResult;I)V
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "result",
            "rCode"
        }
    .end annotation

    const/16 v0, 0x3e8

    const/4 v1, 0x0

    if-ne p2, v0, :cond_0

    const/4 p2, 0x0

    :cond_0
    const/16 v0, -0x64

    if-nez p2, :cond_2

    if-eqz p1, :cond_1

    .line 145
    invoke-virtual {p1}, Lcom/amap/api/services/geocoder/RegeocodeResult;->getRegeocodeAddress()Lcom/amap/api/services/geocoder/RegeocodeAddress;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 146
    invoke-virtual {p1}, Lcom/amap/api/services/geocoder/RegeocodeResult;->getRegeocodeAddress()Lcom/amap/api/services/geocoder/RegeocodeAddress;

    move-result-object p2

    invoke-virtual {p2}, Lcom/amap/api/services/geocoder/RegeocodeAddress;->getFormatAddress()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 153
    invoke-virtual {p1}, Lcom/amap/api/services/geocoder/RegeocodeResult;->getRegeocodeAddress()Lcom/amap/api/services/geocoder/RegeocodeAddress;

    move-result-object p1

    .line 154
    sget-object p2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/Object;

    iget-object v2, p0, Lio/dcloud/js/map/amap/adapter/DHMapUtil$2;->val$point:Lio/dcloud/js/map/amap/adapter/MapPoint;

    invoke-virtual {v2}, Lio/dcloud/js/map/amap/adapter/MapPoint;->getLongitude()D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    aput-object v2, v0, v1

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/DHMapUtil$2;->val$point:Lio/dcloud/js/map/amap/adapter/MapPoint;

    invoke-virtual {v1}, Lio/dcloud/js/map/amap/adapter/MapPoint;->getLatitude()D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const/4 v1, 0x2

    invoke-virtual {p1}, Lcom/amap/api/services/geocoder/RegeocodeAddress;->getFormatAddress()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v1

    const/4 p1, 0x3

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/DHMapUtil$2;->val$coordType:Ljava/lang/String;

    aput-object v1, v0, p1

    const-string/jumbo p1, "{long:%f,lat:%f,addr:\'%s\',type:\'%s\'}"

    invoke-static {p2, p1, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/DHMapUtil$2;->val$webview:Lio/dcloud/common/DHInterface/IWebview;

    iget-object v2, p0, Lio/dcloud/js/map/amap/adapter/DHMapUtil$2;->val$callBackId:Ljava/lang/String;

    .line 155
    sget v4, Lio/dcloud/common/util/JSUtil;->OK:I

    const/4 v5, 0x1

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lio/dcloud/common/util/JSUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;IZZ)V

    goto/16 :goto_2

    :cond_1
    const-string/jumbo p1, "\u5bf9\u4e0d\u8d77\uff0c\u6ca1\u6709\u641c\u7d22\u5230\u76f8\u5173\u6570\u636e\uff01"

    .line 157
    invoke-static {p1}, Lio/dcloud/common/constant/DOMException;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lio/dcloud/common/constant/DOMException;->toJSON(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/DHMapUtil$2;->val$webview:Lio/dcloud/common/DHInterface/IWebview;

    iget-object v2, p0, Lio/dcloud/js/map/amap/adapter/DHMapUtil$2;->val$callBackId:Ljava/lang/String;

    .line 158
    sget v4, Lio/dcloud/common/util/JSUtil;->ERROR:I

    const/4 v5, 0x1

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lio/dcloud/common/util/JSUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;IZZ)V

    goto :goto_2

    :cond_2
    const/16 p1, 0x1b

    const/4 v1, -0x6

    const-string v2, "Maps\u9ad8\u5fb7\u5730\u56fe"

    if-eq p2, p1, :cond_6

    const/16 p1, 0x70c

    if-ne p2, p1, :cond_3

    goto :goto_1

    :cond_3
    const/16 p1, 0x20

    if-eq p2, p1, :cond_5

    const/16 p1, 0x3e9

    if-ne p2, p1, :cond_4

    goto :goto_0

    :cond_4
    const-string/jumbo p1, "\u672a\u77e5\u9519\u8bef"

    .line 167
    sget-object v1, Lio/dcloud/js/map/amap/adapter/AMapLink;->AMapErrorLink:Ljava/lang/String;

    invoke-static {p2, v2, p1, v1}, Lio/dcloud/common/constant/DOMException;->toString(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lio/dcloud/common/constant/DOMException;->toJSON(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v1, p0, Lio/dcloud/js/map/amap/adapter/DHMapUtil$2;->val$webview:Lio/dcloud/common/DHInterface/IWebview;

    iget-object v2, p0, Lio/dcloud/js/map/amap/adapter/DHMapUtil$2;->val$callBackId:Ljava/lang/String;

    .line 168
    sget v4, Lio/dcloud/common/util/JSUtil;->ERROR:I

    const/4 v5, 0x1

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lio/dcloud/common/util/JSUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;IZZ)V

    goto :goto_2

    :cond_5
    :goto_0
    const-string p1, "key\u9a8c\u8bc1\u65e0\u6548\uff01"

    .line 164
    sget-object v0, Lio/dcloud/js/map/amap/adapter/AMapLink;->AMapErrorLink:Ljava/lang/String;

    invoke-static {p2, v2, p1, v0}, Lio/dcloud/common/constant/DOMException;->toString(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lio/dcloud/common/constant/DOMException;->toJSON(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v2, p0, Lio/dcloud/js/map/amap/adapter/DHMapUtil$2;->val$webview:Lio/dcloud/common/DHInterface/IWebview;

    iget-object v3, p0, Lio/dcloud/js/map/amap/adapter/DHMapUtil$2;->val$callBackId:Ljava/lang/String;

    .line 165
    sget v5, Lio/dcloud/common/util/JSUtil;->ERROR:I

    const/4 v6, 0x1

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lio/dcloud/common/util/JSUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;IZZ)V

    goto :goto_2

    :cond_6
    :goto_1
    const-string/jumbo p1, "\u7f51\u7edc\u9519\u8bef"

    .line 161
    sget-object v0, Lio/dcloud/js/map/amap/adapter/AMapLink;->AMapErrorLink:Ljava/lang/String;

    invoke-static {p2, v2, p1, v0}, Lio/dcloud/common/constant/DOMException;->toString(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lio/dcloud/common/constant/DOMException;->toJSON(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v2, p0, Lio/dcloud/js/map/amap/adapter/DHMapUtil$2;->val$webview:Lio/dcloud/common/DHInterface/IWebview;

    iget-object v3, p0, Lio/dcloud/js/map/amap/adapter/DHMapUtil$2;->val$callBackId:Ljava/lang/String;

    .line 162
    sget v5, Lio/dcloud/common/util/JSUtil;->ERROR:I

    const/4 v6, 0x1

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lio/dcloud/common/util/JSUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;IZZ)V

    :goto_2
    return-void
.end method

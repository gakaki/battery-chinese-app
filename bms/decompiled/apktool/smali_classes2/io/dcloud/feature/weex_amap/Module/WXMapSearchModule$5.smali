.class Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$5;
.super Ljava/lang/Object;
.source "WXMapSearchModule.java"

# interfaces
.implements Lcom/amap/api/services/geocoder/GeocodeSearch$OnGeocodeSearchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule;->getCityKey(Lcom/amap/api/services/geocoder/RegeocodeQuery;Lio/dcloud/common/DHInterface/ICallBack;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule;

.field final synthetic val$callBack:Lio/dcloud/common/DHInterface/ICallBack;


# direct methods
.method constructor <init>(Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule;Lio/dcloud/common/DHInterface/ICallBack;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$0",
            "val$callBack"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$5;->this$0:Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule;

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$5;->val$callBack:Lio/dcloud/common/DHInterface/ICallBack;

    .line 384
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
            "geocodeResult",
            "i"
        }
    .end annotation

    return-void
.end method

.method public onRegeocodeSearched(Lcom/amap/api/services/geocoder/RegeocodeResult;I)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "regeocodeResult",
            "i"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 387
    invoke-virtual {p1}, Lcom/amap/api/services/geocoder/RegeocodeResult;->getRegeocodeAddress()Lcom/amap/api/services/geocoder/RegeocodeAddress;

    move-result-object p2

    if-eqz p2, :cond_0

    iget-object p2, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$5;->val$callBack:Lio/dcloud/common/DHInterface/ICallBack;

    .line 388
    invoke-virtual {p1}, Lcom/amap/api/services/geocoder/RegeocodeResult;->getRegeocodeAddress()Lcom/amap/api/services/geocoder/RegeocodeAddress;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/services/geocoder/RegeocodeAddress;->getCity()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-interface {p2, v0, p1}, Lio/dcloud/common/DHInterface/ICallBack;->onCallBack(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lio/dcloud/feature/weex_amap/Module/WXMapSearchModule$5;->val$callBack:Lio/dcloud/common/DHInterface/ICallBack;

    const/4 p2, -0x1

    const/4 v0, 0x0

    .line 390
    invoke-interface {p1, p2, v0}, Lio/dcloud/common/DHInterface/ICallBack;->onCallBack(ILjava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-void
.end method

.class Lcom/mtxny/ibms/HomeBottomFragment1$8;
.super Ljava/lang/Object;
.source "HomeBottomFragment1.java"

# interfaces
.implements Lcom/amap/api/services/geocoder/GeocodeSearch$OnGeocodeSearchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment1;->initAddress(DD)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/HomeBottomFragment1;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment1;)V
    .locals 0

    .line 987
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$8;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGeocodeSearched(Lcom/amap/api/services/geocoder/GeocodeResult;I)V
    .locals 0

    return-void
.end method

.method public onRegeocodeSearched(Lcom/amap/api/services/geocoder/RegeocodeResult;I)V
    .locals 1

    const/16 v0, 0x3e8

    if-ne p2, v0, :cond_0

    .line 991
    invoke-virtual {p1}, Lcom/amap/api/services/geocoder/RegeocodeResult;->getRegeocodeAddress()Lcom/amap/api/services/geocoder/RegeocodeAddress;

    move-result-object p1

    .line 992
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment1$8;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-virtual {p1}, Lcom/amap/api/services/geocoder/RegeocodeAddress;->getFormatAddress()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$902(Lcom/mtxny/ibms/HomeBottomFragment1;Ljava/lang/String;)Ljava/lang/String;

    .line 995
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$8;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$500(Lcom/mtxny/ibms/HomeBottomFragment1;)Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->hideInfoWindow()V

    .line 996
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$8;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$500(Lcom/mtxny/ibms/HomeBottomFragment1;)Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->getObject()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 997
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$8;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$500(Lcom/mtxny/ibms/HomeBottomFragment1;)Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->showInfoWindow()V

    :cond_1
    return-void
.end method

.class Lcom/mtxny/ibms/Trajectory$1;
.super Ljava/lang/Object;
.source "Trajectory.java"

# interfaces
.implements Lcom/amap/api/services/geocoder/GeocodeSearch$OnGeocodeSearchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/Trajectory;->initAddress(Lcom/mtxny/ibms/bean/TrajectoryBean;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/Trajectory;

.field final synthetic val$trajectoryBean:Lcom/mtxny/ibms/bean/TrajectoryBean;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/Trajectory;Lcom/mtxny/ibms/bean/TrajectoryBean;)V
    .locals 0

    .line 277
    iput-object p1, p0, Lcom/mtxny/ibms/Trajectory$1;->this$0:Lcom/mtxny/ibms/Trajectory;

    iput-object p2, p0, Lcom/mtxny/ibms/Trajectory$1;->val$trajectoryBean:Lcom/mtxny/ibms/bean/TrajectoryBean;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGeocodeSearched(Lcom/amap/api/services/geocoder/GeocodeResult;I)V
    .locals 0

    return-void
.end method

.method public onRegeocodeSearched(Lcom/amap/api/services/geocoder/RegeocodeResult;I)V
    .locals 5

    const/16 v0, 0x3e8

    if-ne p2, v0, :cond_2

    .line 281
    invoke-virtual {p1}, Lcom/amap/api/services/geocoder/RegeocodeResult;->getRegeocodeAddress()Lcom/amap/api/services/geocoder/RegeocodeAddress;

    move-result-object p1

    .line 282
    invoke-virtual {p1}, Lcom/amap/api/services/geocoder/RegeocodeAddress;->getFormatAddress()Ljava/lang/String;

    move-result-object p1

    .line 284
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    const/4 v0, 0x0

    const-string v1, "\n"

    if-nez p2, :cond_0

    .line 285
    iget-object p2, p0, Lcom/mtxny/ibms/Trajectory$1;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {p2}, Lcom/mtxny/ibms/Trajectory;->access$000(Lcom/mtxny/ibms/Trajectory;)I

    move-result p2

    invoke-static {p1, p2}, Lcom/mtxny/ibms/util/StringUtil;->splitString(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    const-string p2, ""

    const/4 v2, 0x0

    .line 286
    :goto_0
    array-length v3, p1

    if-ge v2, v3, :cond_1

    .line 287
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object p2, p1, v2

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    move-object p2, v1

    .line 292
    :cond_1
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$1;->this$0:Lcom/mtxny/ibms/Trajectory;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/mtxny/ibms/Trajectory$1;->this$0:Lcom/mtxny/ibms/Trajectory;

    const v4, 0x7f0f0067

    invoke-virtual {v3, v4}, Lcom/mtxny/ibms/Trajectory;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/mtxny/ibms/Trajectory$1;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {v3}, Lcom/mtxny/ibms/Trajectory;->access$100(Lcom/mtxny/ibms/Trajectory;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/mtxny/ibms/Trajectory$1;->this$0:Lcom/mtxny/ibms/Trajectory;

    const v4, 0x7f0f006b

    .line 293
    invoke-virtual {v3, v4}, Lcom/mtxny/ibms/Trajectory;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/mtxny/ibms/Trajectory$1;->val$trajectoryBean:Lcom/mtxny/ibms/bean/TrajectoryBean;

    invoke-virtual {v3}, Lcom/mtxny/ibms/bean/TrajectoryBean;->getData()Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryData;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryData;->getData()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;

    invoke-virtual {v3}, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;->getCreatetime()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/Trajectory$1;->this$0:Lcom/mtxny/ibms/Trajectory;

    const v3, 0x7f0f005c

    .line 294
    invoke-virtual {v1, v3}, Lcom/mtxny/ibms/Trajectory;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/mtxny/ibms/Trajectory$1;->this$0:Lcom/mtxny/ibms/Trajectory;

    const v1, 0x7f0f0062

    .line 295
    invoke-virtual {p2, v1}, Lcom/mtxny/ibms/Trajectory;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/mtxny/ibms/Trajectory$1;->val$trajectoryBean:Lcom/mtxny/ibms/bean/TrajectoryBean;

    invoke-virtual {p2}, Lcom/mtxny/ibms/bean/TrajectoryBean;->getData()Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryData;

    move-result-object p2

    invoke-virtual {p2}, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryData;->getData()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;

    invoke-virtual {p2}, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;->getDistance()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "km\n"

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/mtxny/ibms/Trajectory$1;->this$0:Lcom/mtxny/ibms/Trajectory;

    const v1, 0x7f0f029b

    .line 296
    invoke-virtual {p2, v1}, Lcom/mtxny/ibms/Trajectory;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/mtxny/ibms/Trajectory$1;->val$trajectoryBean:Lcom/mtxny/ibms/bean/TrajectoryBean;

    invoke-virtual {p2}, Lcom/mtxny/ibms/bean/TrajectoryBean;->getData()Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryData;

    move-result-object p2

    invoke-virtual {p2}, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryData;->getData()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;

    invoke-virtual {p2}, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;->getSpeed()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "km/h"

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/mtxny/ibms/Trajectory;->mWindowText:Ljava/lang/String;

    .line 297
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$1;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {p1}, Lcom/mtxny/ibms/Trajectory;->access$200(Lcom/mtxny/ibms/Trajectory;)Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;->getMarker()Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->showInfoWindow()V

    :cond_2
    return-void
.end method

.class Lcom/mtxny/ibms/Trajectory$6;
.super Ljava/lang/Object;
.source "Trajectory.java"

# interfaces
.implements Lcom/amap/api/services/geocoder/GeocodeSearch$OnGeocodeSearchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/Trajectory;->onMarkerClick(Lcom/amap/api/maps/model/Marker;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/Trajectory;

.field final synthetic val$finalIndex:I


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/Trajectory;I)V
    .locals 0

    .line 778
    iput-object p1, p0, Lcom/mtxny/ibms/Trajectory$6;->this$0:Lcom/mtxny/ibms/Trajectory;

    iput p2, p0, Lcom/mtxny/ibms/Trajectory$6;->val$finalIndex:I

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

    if-ne p2, v0, :cond_3

    .line 782
    invoke-virtual {p1}, Lcom/amap/api/services/geocoder/RegeocodeResult;->getRegeocodeAddress()Lcom/amap/api/services/geocoder/RegeocodeAddress;

    move-result-object p1

    .line 783
    invoke-static {}, Ljava/text/NumberFormat;->getNumberInstance()Ljava/text/NumberFormat;

    move-result-object p2

    const/4 v0, 0x2

    .line 784
    invoke-virtual {p2, v0}, Ljava/text/NumberFormat;->setMaximumFractionDigits(I)V

    .line 786
    invoke-virtual {p1}, Lcom/amap/api/services/geocoder/RegeocodeAddress;->getFormatAddress()Ljava/lang/String;

    move-result-object p1

    .line 788
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "\n"

    if-nez v0, :cond_0

    .line 789
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory$6;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {v0}, Lcom/mtxny/ibms/Trajectory;->access$000(Lcom/mtxny/ibms/Trajectory;)I

    move-result v0

    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/StringUtil;->splitString(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    const-string v2, ""

    .line 790
    :goto_0
    array-length v3, p1

    if-ge v0, v3, :cond_1

    .line 791
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v2, p1, v0

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    move-object v2, v1

    .line 797
    :cond_1
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$6;->this$0:Lcom/mtxny/ibms/Trajectory;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/mtxny/ibms/Trajectory$6;->this$0:Lcom/mtxny/ibms/Trajectory;

    const v4, 0x7f0f0067

    invoke-virtual {v3, v4}, Lcom/mtxny/ibms/Trajectory;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/mtxny/ibms/Trajectory$6;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {v3}, Lcom/mtxny/ibms/Trajectory;->access$100(Lcom/mtxny/ibms/Trajectory;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/mtxny/ibms/Trajectory$6;->this$0:Lcom/mtxny/ibms/Trajectory;

    const v4, 0x7f0f006b

    .line 798
    invoke-virtual {v3, v4}, Lcom/mtxny/ibms/Trajectory;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/mtxny/ibms/Trajectory$6;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {v3}, Lcom/mtxny/ibms/Trajectory;->access$300(Lcom/mtxny/ibms/Trajectory;)Lcom/mtxny/ibms/bean/TrajectoryBean;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mtxny/ibms/bean/TrajectoryBean;->getData()Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryData;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryData;->getData()Ljava/util/List;

    move-result-object v3

    iget v4, p0, Lcom/mtxny/ibms/Trajectory$6;->val$finalIndex:I

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;

    invoke-virtual {v3}, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;->getCreatetime()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/Trajectory$6;->this$0:Lcom/mtxny/ibms/Trajectory;

    const v3, 0x7f0f005c

    .line 799
    invoke-virtual {v1, v3}, Lcom/mtxny/ibms/Trajectory;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/Trajectory$6;->this$0:Lcom/mtxny/ibms/Trajectory;

    const v2, 0x7f0f0062

    .line 800
    invoke-virtual {v1, v2}, Lcom/mtxny/ibms/Trajectory;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/Trajectory$6;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {v1}, Lcom/mtxny/ibms/Trajectory;->access$300(Lcom/mtxny/ibms/Trajectory;)Lcom/mtxny/ibms/bean/TrajectoryBean;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/TrajectoryBean;->getData()Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryData;->getData()Ljava/util/List;

    move-result-object v1

    iget v2, p0, Lcom/mtxny/ibms/Trajectory$6;->val$finalIndex:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;->getDistance()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    float-to-double v1, v1

    invoke-virtual {p2, v1, v2}, Ljava/text/NumberFormat;->format(D)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "km\n"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/mtxny/ibms/Trajectory$6;->this$0:Lcom/mtxny/ibms/Trajectory;

    const v1, 0x7f0f029b

    .line 801
    invoke-virtual {p2, v1}, Lcom/mtxny/ibms/Trajectory;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/mtxny/ibms/Trajectory$6;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {p2}, Lcom/mtxny/ibms/Trajectory;->access$300(Lcom/mtxny/ibms/Trajectory;)Lcom/mtxny/ibms/bean/TrajectoryBean;

    move-result-object p2

    invoke-virtual {p2}, Lcom/mtxny/ibms/bean/TrajectoryBean;->getData()Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryData;

    move-result-object p2

    invoke-virtual {p2}, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryData;->getData()Ljava/util/List;

    move-result-object p2

    iget v1, p0, Lcom/mtxny/ibms/Trajectory$6;->val$finalIndex:I

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;

    invoke-virtual {p2}, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;->getSpeed()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "km/h"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/mtxny/ibms/Trajectory;->mWindowText:Ljava/lang/String;

    .line 804
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$6;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {p1}, Lcom/mtxny/ibms/Trajectory;->access$1100(Lcom/mtxny/ibms/Trajectory;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 805
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$6;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {p1}, Lcom/mtxny/ibms/Trajectory;->access$200(Lcom/mtxny/ibms/Trajectory;)Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/maps/utils/overlay/SmoothMoveMarker;->getMarker()Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->showInfoWindow()V

    goto :goto_1

    .line 807
    :cond_2
    iget-object p1, p0, Lcom/mtxny/ibms/Trajectory$6;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {p1}, Lcom/mtxny/ibms/Trajectory;->access$1200(Lcom/mtxny/ibms/Trajectory;)Lcom/amap/api/maps/model/Marker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->showInfoWindow()V

    :cond_3
    :goto_1
    return-void
.end method

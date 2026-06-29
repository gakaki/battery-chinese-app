.class Lcom/mtxny/ibms/ElectronicFence$5;
.super Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;
.source "ElectronicFence.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/ElectronicFence;->getElefenceIndex()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/ElectronicFence;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/ElectronicFence;)V
    .locals 0

    .line 148
    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFence$5;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lokhttp3/Call;Ljava/lang/Exception;)V
    .locals 0

    .line 151
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFence$5;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    const p2, 0x7f0f0243

    invoke-static {p1, p2}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;I)V

    return-void
.end method

.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 148
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/ElectronicFence$5;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 157
    :try_start_0
    const-class v2, Lcom/mtxny/ibms/bean/ElectronicFenceBean;

    invoke-static {p1, v2}, Lcom/mtxny/ibms/util/GsonUtil;->GsonToBean(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/bean/ElectronicFenceBean;

    if-nez p1, :cond_0

    .line 159
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFence$5;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    const v2, 0x7f0f0243

    invoke-static {p1, v2}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;I)V

    return-void

    .line 162
    :cond_0
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ElectronicFenceBean;->getResult()Ljava/lang/String;

    move-result-object v2

    const-string v3, "1"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 163
    iget-object v2, p0, Lcom/mtxny/ibms/ElectronicFence$5;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    invoke-static {v2}, Lcom/mtxny/ibms/ElectronicFence;->access$400(Lcom/mtxny/ibms/ElectronicFence;)Lcom/mtxny/ibms/ElectronicFenceAdapter;

    move-result-object v2

    iget-object v2, v2, Lcom/mtxny/ibms/ElectronicFenceAdapter;->mList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 164
    iget-object v2, p0, Lcom/mtxny/ibms/ElectronicFence$5;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    invoke-static {v2}, Lcom/mtxny/ibms/ElectronicFence;->access$400(Lcom/mtxny/ibms/ElectronicFence;)Lcom/mtxny/ibms/ElectronicFenceAdapter;

    move-result-object v2

    iget-object v2, v2, Lcom/mtxny/ibms/ElectronicFenceAdapter;->mList:Ljava/util/List;

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ElectronicFenceBean;->getData()Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean;->getRows()Ljava/util/List;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 165
    iget-object v2, p0, Lcom/mtxny/ibms/ElectronicFence$5;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    invoke-static {v2}, Lcom/mtxny/ibms/ElectronicFence;->access$400(Lcom/mtxny/ibms/ElectronicFence;)Lcom/mtxny/ibms/ElectronicFenceAdapter;

    move-result-object v2

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ElectronicFenceBean;->getData()Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean;->getAddress()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/mtxny/ibms/ElectronicFenceAdapter;->address:Ljava/lang/String;

    .line 166
    iget-object v2, p0, Lcom/mtxny/ibms/ElectronicFence$5;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    invoke-static {v2}, Lcom/mtxny/ibms/ElectronicFence;->access$400(Lcom/mtxny/ibms/ElectronicFence;)Lcom/mtxny/ibms/ElectronicFenceAdapter;

    move-result-object v2

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ElectronicFenceBean;->getData()Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean;->getNow_user_id()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v2, Lcom/mtxny/ibms/ElectronicFenceAdapter;->now_user_id:Ljava/lang/String;

    .line 168
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFence$5;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    invoke-static {p1}, Lcom/mtxny/ibms/ElectronicFence;->access$400(Lcom/mtxny/ibms/ElectronicFence;)Lcom/mtxny/ibms/ElectronicFenceAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/ElectronicFenceAdapter;->notifyDataSetChanged()V

    .line 170
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFence$5;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    iget-object p1, p1, Lcom/mtxny/ibms/ElectronicFence;->existNums:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    const/4 p1, 0x0

    .line 171
    :goto_0
    iget-object v2, p0, Lcom/mtxny/ibms/ElectronicFence$5;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    invoke-static {v2}, Lcom/mtxny/ibms/ElectronicFence;->access$400(Lcom/mtxny/ibms/ElectronicFence;)Lcom/mtxny/ibms/ElectronicFenceAdapter;

    move-result-object v2

    iget-object v2, v2, Lcom/mtxny/ibms/ElectronicFenceAdapter;->mList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge p1, v2, :cond_1

    .line 172
    iget-object v2, p0, Lcom/mtxny/ibms/ElectronicFence$5;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    invoke-static {v2}, Lcom/mtxny/ibms/ElectronicFence;->access$400(Lcom/mtxny/ibms/ElectronicFence;)Lcom/mtxny/ibms/ElectronicFenceAdapter;

    move-result-object v2

    iget-object v2, v2, Lcom/mtxny/ibms/ElectronicFenceAdapter;->mList:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem;

    .line 173
    iget-object v3, p0, Lcom/mtxny/ibms/ElectronicFence$5;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    iget-object v3, v3, Lcom/mtxny/ibms/ElectronicFence;->existNums:Ljava/util/ArrayList;

    invoke-virtual {v2}, Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem;->getNumber()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 177
    :cond_1
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFence$5;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    invoke-static {p1}, Lcom/mtxny/ibms/ElectronicFence;->access$400(Lcom/mtxny/ibms/ElectronicFence;)Lcom/mtxny/ibms/ElectronicFenceAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/ElectronicFenceAdapter;->getItemCount()I

    move-result p1

    if-nez p1, :cond_2

    .line 178
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFence$5;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    iget-object p1, p1, Lcom/mtxny/ibms/ElectronicFence;->qsNoDataView:Lcom/mtxny/ibms/widget/QSNotDataNetworkView;

    invoke-virtual {p1}, Lcom/mtxny/ibms/widget/QSNotDataNetworkView;->getInstance()Lcom/mtxny/ibms/widget/QSNotDataNetworkView;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/mtxny/ibms/widget/QSNotDataNetworkView;->setCurrentType(I)Lcom/mtxny/ibms/widget/QSNotDataNetworkView;

    move-result-object p1

    .line 179
    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/widget/QSNotDataNetworkView;->setVisibility(I)V

    goto :goto_1

    .line 182
    :cond_2
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFence$5;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    iget-object p1, p1, Lcom/mtxny/ibms/ElectronicFence;->qsNoDataView:Lcom/mtxny/ibms/widget/QSNotDataNetworkView;

    invoke-virtual {p1}, Lcom/mtxny/ibms/widget/QSNotDataNetworkView;->getInstance()Lcom/mtxny/ibms/widget/QSNotDataNetworkView;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/mtxny/ibms/widget/QSNotDataNetworkView;->setCurrentType(I)Lcom/mtxny/ibms/widget/QSNotDataNetworkView;

    move-result-object p1

    const/16 v2, 0x8

    invoke-virtual {p1, v2}, Lcom/mtxny/ibms/widget/QSNotDataNetworkView;->setVisibility(I)V

    .line 185
    :goto_1
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFence$5;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    new-instance v2, Lcom/amap/api/services/geocoder/GeocodeSearch;

    iget-object v3, p0, Lcom/mtxny/ibms/ElectronicFence$5;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    invoke-direct {v2, v3}, Lcom/amap/api/services/geocoder/GeocodeSearch;-><init>(Landroid/content/Context;)V

    invoke-static {p1, v2}, Lcom/mtxny/ibms/ElectronicFence;->access$502(Lcom/mtxny/ibms/ElectronicFence;Lcom/amap/api/services/geocoder/GeocodeSearch;)Lcom/amap/api/services/geocoder/GeocodeSearch;

    .line 186
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFence$5;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    invoke-static {p1}, Lcom/mtxny/ibms/ElectronicFence;->access$500(Lcom/mtxny/ibms/ElectronicFence;)Lcom/amap/api/services/geocoder/GeocodeSearch;

    move-result-object p1

    iget-object v2, p0, Lcom/mtxny/ibms/ElectronicFence$5;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    invoke-virtual {p1, v2}, Lcom/amap/api/services/geocoder/GeocodeSearch;->setOnGeocodeSearchListener(Lcom/amap/api/services/geocoder/GeocodeSearch$OnGeocodeSearchListener;)V

    .line 189
    new-instance p1, Lcom/amap/api/services/core/LatLonPoint;

    iget-object v2, p0, Lcom/mtxny/ibms/ElectronicFence$5;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    invoke-static {v2}, Lcom/mtxny/ibms/ElectronicFence;->access$200(Lcom/mtxny/ibms/ElectronicFence;)D

    move-result-wide v2

    iget-object v4, p0, Lcom/mtxny/ibms/ElectronicFence$5;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    invoke-static {v4}, Lcom/mtxny/ibms/ElectronicFence;->access$300(Lcom/mtxny/ibms/ElectronicFence;)D

    move-result-wide v4

    invoke-direct {p1, v2, v3, v4, v5}, Lcom/amap/api/services/core/LatLonPoint;-><init>(DD)V

    .line 190
    new-instance v2, Lcom/amap/api/services/geocoder/RegeocodeQuery;

    const/high16 v3, 0x43480000    # 200.0f

    const-string v4, "autonavi"

    invoke-direct {v2, p1, v3, v4}, Lcom/amap/api/services/geocoder/RegeocodeQuery;-><init>(Lcom/amap/api/services/core/LatLonPoint;FLjava/lang/String;)V

    .line 191
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFence$5;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    invoke-static {p1}, Lcom/mtxny/ibms/ElectronicFence;->access$500(Lcom/mtxny/ibms/ElectronicFence;)Lcom/amap/api/services/geocoder/GeocodeSearch;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/amap/api/services/geocoder/GeocodeSearch;->getFromLocationAsyn(Lcom/amap/api/services/geocoder/RegeocodeQuery;)V

    goto :goto_2

    .line 193
    :cond_3
    iget-object v2, p0, Lcom/mtxny/ibms/ElectronicFence$5;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    iget-object v2, v2, Lcom/mtxny/ibms/ElectronicFence;->qsNoDataView:Lcom/mtxny/ibms/widget/QSNotDataNetworkView;

    invoke-virtual {v2}, Lcom/mtxny/ibms/widget/QSNotDataNetworkView;->getInstance()Lcom/mtxny/ibms/widget/QSNotDataNetworkView;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/mtxny/ibms/widget/QSNotDataNetworkView;->setCurrentType(I)Lcom/mtxny/ibms/widget/QSNotDataNetworkView;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/mtxny/ibms/widget/QSNotDataNetworkView;->setVisibility(I)V

    .line 194
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ElectronicFenceBean;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    .line 197
    iget-object v2, p0, Lcom/mtxny/ibms/ElectronicFence$5;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    iget-object v2, v2, Lcom/mtxny/ibms/ElectronicFence;->qsNoDataView:Lcom/mtxny/ibms/widget/QSNotDataNetworkView;

    invoke-virtual {v2}, Lcom/mtxny/ibms/widget/QSNotDataNetworkView;->getInstance()Lcom/mtxny/ibms/widget/QSNotDataNetworkView;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/mtxny/ibms/widget/QSNotDataNetworkView;->setCurrentType(I)Lcom/mtxny/ibms/widget/QSNotDataNetworkView;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/mtxny/ibms/widget/QSNotDataNetworkView;->setVisibility(I)V

    .line 198
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_2
    return-void
.end method

.class public final Lcom/amap/api/col/3sl/d$c;
.super Landroid/os/Handler;
.source "AmapLocationManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3sl/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "c"
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/d;


# direct methods
.method public constructor <init>(Lcom/amap/api/col/3sl/d;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/d$c;->a:Lcom/amap/api/col/3sl/d;

    .line 906
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/amap/api/col/3sl/d;Landroid/os/Looper;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/d$c;->a:Lcom/amap/api/col/3sl/d;

    .line 902
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .locals 5

    const/4 v0, 0x0

    .line 913
    :try_start_0
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/d$c;->a:Lcom/amap/api/col/3sl/d;

    .line 914
    iget-boolean v1, v1, Lcom/amap/api/col/3sl/d;->r:Z

    if-eqz v1, :cond_0

    return-void

    .line 917
    :cond_0
    iget v1, p1, Landroid/os/Message;->what:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x1

    if-eq v1, v2, :cond_6

    const/4 v2, 0x2

    const/16 v3, 0xd

    if-eq v1, v2, :cond_4

    const/16 v2, 0x11

    if-eq v1, v2, :cond_3

    const/16 v2, 0x12

    if-eq v1, v2, :cond_2

    const-string v4, "optBundle"

    packed-switch v1, :pswitch_data_0

    packed-switch v1, :pswitch_data_1

    packed-switch v1, :pswitch_data_2

    goto/16 :goto_1

    :pswitch_0
    :try_start_1
    const-string v0, "handleMessage RESULT_COARSE_GEO_SUCCESS"

    .line 1023
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    iget-object v1, p0, Lcom/amap/api/col/3sl/d$c;->a:Lcom/amap/api/col/3sl/d;

    .line 1024
    invoke-static {v1}, Lcom/amap/api/col/3sl/d;->c(Lcom/amap/api/col/3sl/d;)Lcom/amap/api/col/3sl/g;

    move-result-object v1

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/amap/api/col/3sl/d$c;->a:Lcom/amap/api/col/3sl/d;

    .line 1025
    invoke-static {v1}, Lcom/amap/api/col/3sl/d;->c(Lcom/amap/api/col/3sl/d;)Lcom/amap/api/col/3sl/g;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/amap/api/col/3sl/g;->a(Landroid/os/Bundle;)V

    return-void

    :pswitch_1
    const-string v0, "handleMessage RESULT_COARSE_LOCATIONCHANGE"

    .line 1001
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    iget-object v1, p0, Lcom/amap/api/col/3sl/d$c;->a:Lcom/amap/api/col/3sl/d;

    .line 1002
    iget-object v1, v1, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-static {v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Lcom/amap/api/location/AMapLocationClientOption;)Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {p1, v4, v1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/d$c;->a:Lcom/amap/api/col/3sl/d;

    const/16 v2, 0xf

    .line 1003
    invoke-static {v1, v2, p1}, Lcom/amap/api/col/3sl/d;->a(Lcom/amap/api/col/3sl/d;ILandroid/os/Bundle;)V

    return-void

    :pswitch_2
    const/16 v1, 0x86b

    .line 967
    invoke-static {v0, v1}, Lcom/autonavi/aps/amapapi/utils/h;->a(Ljava/lang/String;I)V

    :pswitch_3
    const-string v0, "handleMessage RESULT_COARSE_LOCATIONSUCCESS"

    .line 971
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    const/16 v2, 0x404

    .line 972
    iput v2, v1, Landroid/os/Message;->what:I

    .line 973
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    iput-object p1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$c;->a:Lcom/amap/api/col/3sl/d;

    .line 974
    iget-object p1, p1, Lcom/amap/api/col/3sl/d;->B:Lcom/amap/api/col/3sl/d$a;

    invoke-virtual {p1, v1}, Lcom/amap/api/col/3sl/d$a;->sendMessage(Landroid/os/Message;)Z

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$c;->a:Lcom/amap/api/col/3sl/d;

    .line 976
    invoke-static {p1}, Lcom/amap/api/col/3sl/d;->a(Lcom/amap/api/col/3sl/d;)Lcom/amap/api/location/AMapLocationClientOption;

    move-result-object p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$c;->a:Lcom/amap/api/col/3sl/d;

    invoke-static {p1}, Lcom/amap/api/col/3sl/d;->a(Lcom/amap/api/col/3sl/d;)Lcom/amap/api/location/AMapLocationClientOption;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->getCacheCallBack()Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$c;->a:Lcom/amap/api/col/3sl/d;

    iget-object p1, p1, Lcom/amap/api/col/3sl/d;->c:Lcom/amap/api/col/3sl/d$c;

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$c;->a:Lcom/amap/api/col/3sl/d;

    .line 977
    iget-object p1, p1, Lcom/amap/api/col/3sl/d;->c:Lcom/amap/api/col/3sl/d$c;

    invoke-virtual {p1, v3}, Lcom/amap/api/col/3sl/d$c;->removeMessages(I)V

    return-void

    :pswitch_4
    const-string v0, "handleMessage RESULT_NETWORK_LOCATIONCHANGE"

    .line 992
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    iget-object v1, p0, Lcom/amap/api/col/3sl/d$c;->a:Lcom/amap/api/col/3sl/d;

    .line 993
    iget-object v1, v1, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-static {v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Lcom/amap/api/location/AMapLocationClientOption;)Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {p1, v4, v1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/d$c;->a:Lcom/amap/api/col/3sl/d;

    .line 994
    invoke-static {v1, v2, p1}, Lcom/amap/api/col/3sl/d;->a(Lcom/amap/api/col/3sl/d;ILandroid/os/Bundle;)V

    return-void

    :pswitch_5
    const-string v0, "handleMessage RESULT_CACHE_CALLBACK"

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$c;->a:Lcom/amap/api/col/3sl/d;

    .line 920
    iget-object p1, p1, Lcom/amap/api/col/3sl/d;->a:Lcom/autonavi/aps/amapapi/model/a;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$c;->a:Lcom/amap/api/col/3sl/d;

    .line 921
    iget-object v1, p1, Lcom/amap/api/col/3sl/d;->a:Lcom/autonavi/aps/amapapi/model/a;

    invoke-static {p1, v1}, Lcom/amap/api/col/3sl/d;->a(Lcom/amap/api/col/3sl/d;Lcom/amap/api/location/AMapLocation;)V

    return-void

    .line 923
    :cond_1
    new-instance p1, Lcom/amap/api/location/AMapLocation;

    const-string v1, "LBS"

    invoke-direct {p1, v1}, Lcom/amap/api/location/AMapLocation;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x21

    .line 924
    invoke-virtual {p1, v1}, Lcom/amap/api/location/AMapLocation;->setErrorCode(I)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/d$c;->a:Lcom/amap/api/col/3sl/d;

    .line 925
    invoke-static {v1, p1}, Lcom/amap/api/col/3sl/d;->a(Lcom/amap/api/col/3sl/d;Lcom/amap/api/location/AMapLocation;)V

    return-void

    :pswitch_6
    const-string v0, "handleMessage RESULT_LBS_ON_CALLBACK"

    .line 930
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/location/AMapLocation;

    iget-object v1, p0, Lcom/amap/api/col/3sl/d$c;->a:Lcom/amap/api/col/3sl/d;

    .line 931
    invoke-static {v1, p1}, Lcom/amap/api/col/3sl/d;->a(Lcom/amap/api/col/3sl/d;Lcom/amap/api/location/AMapLocation;)V

    return-void

    :pswitch_7
    const-string v0, "handleMessage RESULT_INSTALLED_MOCK_APP"

    .line 1037
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v1, "installMockApp"

    .line 1038
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    invoke-static {p1}, Lcom/amap/api/col/3sl/d;->b(Z)Z

    goto/16 :goto_1

    :pswitch_8
    const/16 v1, 0x85d    # 3.0E-42f

    .line 941
    invoke-static {v0, v1}, Lcom/autonavi/aps/amapapi/utils/h;->a(Ljava/lang/String;I)V

    goto :goto_0

    :pswitch_9
    const-string v0, "handleMessage RESULT_NGPS_ABLE"

    .line 1030
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    iget-object v1, p0, Lcom/amap/api/col/3sl/d$c;->a:Lcom/amap/api/col/3sl/d;

    const-string v2, "ngpsAble"

    .line 1031
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    invoke-static {v1, p1}, Lcom/amap/api/col/3sl/d;->b(Lcom/amap/api/col/3sl/d;Z)Z

    return-void

    :pswitch_a
    const-string v0, "handleMessage RESULT_GPS_GEO_SUCCESS"

    .line 1009
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    iget-object v1, p0, Lcom/amap/api/col/3sl/d$c;->a:Lcom/amap/api/col/3sl/d;

    .line 1010
    iget-object v1, v1, Lcom/amap/api/col/3sl/d;->d:Lcom/amap/api/col/3sl/h;

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/amap/api/col/3sl/d$c;->a:Lcom/amap/api/col/3sl/d;

    .line 1011
    iget-object v1, v1, Lcom/amap/api/col/3sl/d;->d:Lcom/amap/api/col/3sl/h;

    invoke-virtual {v1, p1}, Lcom/amap/api/col/3sl/h;->a(Landroid/os/Bundle;)V

    return-void

    :pswitch_b
    const-string v0, "handleMessage RESULT_GPS_LOCATIONCHANGE"

    .line 983
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    iget-object v1, p0, Lcom/amap/api/col/3sl/d$c;->a:Lcom/amap/api/col/3sl/d;

    .line 984
    iget-object v1, v1, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-static {v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Lcom/amap/api/location/AMapLocationClientOption;)Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {p1, v4, v1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/d$c;->a:Lcom/amap/api/col/3sl/d;

    const/16 v2, 0xa

    .line 985
    invoke-static {v1, v2, p1}, Lcom/amap/api/col/3sl/d;->a(Lcom/amap/api/col/3sl/d;ILandroid/os/Bundle;)V

    return-void

    :cond_2
    const-string v0, "handleMessage RESULT_NETWORK_GEO_SUCCESS"

    .line 1016
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    iget-object v1, p0, Lcom/amap/api/col/3sl/d$c;->a:Lcom/amap/api/col/3sl/d;

    .line 1017
    invoke-static {v1}, Lcom/amap/api/col/3sl/d;->b(Lcom/amap/api/col/3sl/d;)Lcom/amap/api/col/3sl/k;

    move-result-object v1

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/amap/api/col/3sl/d$c;->a:Lcom/amap/api/col/3sl/d;

    .line 1018
    invoke-static {v1}, Lcom/amap/api/col/3sl/d;->b(Lcom/amap/api/col/3sl/d;)Lcom/amap/api/col/3sl/k;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/amap/api/col/3sl/k;->a(Landroid/os/Bundle;)V

    return-void

    :cond_3
    const/16 v1, 0x853

    .line 956
    invoke-static {v0, v1}, Lcom/autonavi/aps/amapapi/utils/h;->a(Ljava/lang/String;I)V

    :pswitch_c
    const-string v0, "handleMessage RESULT_NETWORK_LOCATIONSUCCESS"

    .line 960
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    const/16 v2, 0x10

    .line 961
    iput v2, v1, Landroid/os/Message;->what:I

    .line 962
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    iput-object p1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$c;->a:Lcom/amap/api/col/3sl/d;

    .line 963
    iget-object p1, p1, Lcom/amap/api/col/3sl/d;->B:Lcom/amap/api/col/3sl/d$a;

    invoke-virtual {p1, v1}, Lcom/amap/api/col/3sl/d$a;->sendMessage(Landroid/os/Message;)Z

    return-void

    :cond_4
    :goto_0
    const-string v0, "handleMessage RESULT_GPS_LOCATIONSUCCESS"

    .line 945
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    const/16 v2, 0xc

    .line 946
    iput v2, v1, Landroid/os/Message;->what:I

    .line 947
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    iput-object p1, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$c;->a:Lcom/amap/api/col/3sl/d;

    .line 948
    iget-object p1, p1, Lcom/amap/api/col/3sl/d;->B:Lcom/amap/api/col/3sl/d$a;

    invoke-virtual {p1, v1}, Lcom/amap/api/col/3sl/d$a;->sendMessage(Landroid/os/Message;)Z

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$c;->a:Lcom/amap/api/col/3sl/d;

    .line 950
    invoke-static {p1}, Lcom/amap/api/col/3sl/d;->a(Lcom/amap/api/col/3sl/d;)Lcom/amap/api/location/AMapLocationClientOption;

    move-result-object p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$c;->a:Lcom/amap/api/col/3sl/d;

    invoke-static {p1}, Lcom/amap/api/col/3sl/d;->a(Lcom/amap/api/col/3sl/d;)Lcom/amap/api/location/AMapLocationClientOption;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->getCacheCallBack()Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$c;->a:Lcom/amap/api/col/3sl/d;

    iget-object p1, p1, Lcom/amap/api/col/3sl/d;->c:Lcom/amap/api/col/3sl/d$c;

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$c;->a:Lcom/amap/api/col/3sl/d;

    .line 951
    iget-object p1, p1, Lcom/amap/api/col/3sl/d;->c:Lcom/amap/api/col/3sl/d$c;

    invoke-virtual {p1, v3}, Lcom/amap/api/col/3sl/d$c;->removeMessages(I)V

    :cond_5
    :goto_1
    return-void

    :cond_6
    const-string v0, "handleMessage RESULT_LBS_LOCATIONSUCCESS"

    iget-object v1, p0, Lcom/amap/api/col/3sl/d$c;->a:Lcom/amap/api/col/3sl/d;

    .line 935
    iget-object v1, v1, Lcom/amap/api/col/3sl/d;->B:Lcom/amap/api/col/3sl/d$a;

    invoke-virtual {v1}, Lcom/amap/api/col/3sl/d$a;->obtainMessage()Landroid/os/Message;

    move-result-object v1

    const/16 v2, 0xb

    .line 936
    iput v2, v1, Landroid/os/Message;->what:I

    .line 937
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$c;->a:Lcom/amap/api/col/3sl/d;

    .line 938
    iget-object p1, p1, Lcom/amap/api/col/3sl/d;->B:Lcom/amap/api/col/3sl/d$a;

    invoke-virtual {p1, v1}, Lcom/amap/api/col/3sl/d$a;->sendMessage(Landroid/os/Message;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    if-nez v0, :cond_7

    const-string v0, "handleMessage"

    :cond_7
    const-string v1, "AmapLocationManager$MainHandler"

    .line 1047
    invoke-static {p1, v1, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0xd
        :pswitch_5
        :pswitch_4
        :pswitch_c
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x64
        :pswitch_2
        :pswitch_3
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

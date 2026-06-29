.class public final Lcom/amap/api/col/3sl/d$a;
.super Landroid/os/Handler;
.source "AmapLocationManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3sl/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/d;


# direct methods
.method public constructor <init>(Lcom/amap/api/col/3sl/d;Landroid/os/Looper;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2038
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .locals 9

    const/4 v0, 0x0

    .line 2048
    :try_start_0
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 2049
    sget-boolean v1, Lcom/autonavi/aps/amapapi/utils/a;->h:Z

    if-eqz v1, :cond_0

    const-string p1, "AMapLocationClient"

    const-string v1, "SERVICE_NOT_AVAILABLE"

    .line 2050
    invoke-static {p1, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2053
    :cond_0
    iget v1, p1, Landroid/os/Message;->what:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 v2, 0xb

    if-eq v1, v2, :cond_9

    const/16 v2, 0xc

    if-eq v1, v2, :cond_8

    const/16 v2, 0x10

    if-eq v1, v2, :cond_7

    const/16 v3, 0x3f3

    const/16 v4, 0xe

    if-eq v1, v3, :cond_6

    packed-switch v1, :pswitch_data_0

    const/16 v3, 0x401

    const-wide/32 v4, 0x493e0

    packed-switch v1, :pswitch_data_1

    const-string v6, "objHash"

    const/16 v7, 0x409

    packed-switch v1, :pswitch_data_2

    goto/16 :goto_0

    .line 2250
    :pswitch_0
    :try_start_1
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v1, "mapLoc"

    .line 2251
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Lcom/amap/api/location/AMapLocation;

    const-string v2, "entity"

    .line 2252
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Lcom/autonavi/aps/amapapi/a;

    const-string v3, "ex"

    .line 2253
    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2254
    invoke-static {p1, v1, v2}, Lcom/amap/api/col/3sl/d;->a(Lcom/amap/api/col/3sl/d;Lcom/amap/api/location/AMapLocation;Lcom/autonavi/aps/amapapi/a;)V

    goto/16 :goto_0

    :pswitch_1
    const-string v0, "handleMessage ACTION_REBOOT_NETWORK_LOCATION"

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2227
    invoke-static {p1}, Lcom/amap/api/col/3sl/d;->b(Lcom/amap/api/col/3sl/d;)Lcom/amap/api/col/3sl/k;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/col/3sl/k;->b()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2232
    invoke-static {p1}, Lcom/amap/api/col/3sl/d;->b(Lcom/amap/api/col/3sl/d;)Lcom/amap/api/col/3sl/k;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/col/3sl/k;->a()V

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2233
    invoke-static {p1}, Lcom/amap/api/col/3sl/d;->b(Lcom/amap/api/col/3sl/d;)Lcom/amap/api/col/3sl/k;

    move-result-object p1

    iget-object v1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    iget-object v1, v1, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {p1, v1}, Lcom/amap/api/col/3sl/k;->a(Lcom/amap/api/location/AMapLocationClientOption;)V

    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2235
    invoke-static {p1, v7, v4, v5}, Lcom/amap/api/col/3sl/d;->a(Lcom/amap/api/col/3sl/d;IJ)V

    return-void

    :pswitch_2
    const-string v0, "handleMessage STOP_NETWORK_LOCATION"

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2175
    invoke-static {p1}, Lcom/amap/api/col/3sl/d;->b(Lcom/amap/api/col/3sl/d;)Lcom/amap/api/col/3sl/k;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/col/3sl/k;->a()V

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2176
    invoke-static {p1, v7}, Lcom/amap/api/col/3sl/d;->a(Lcom/amap/api/col/3sl/d;I)V

    return-void

    :pswitch_3
    const-string v0, "handleMessage START_NETWORK_LOCATION"

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2137
    iget-object p1, p1, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->isSysNetworkLocEnable()Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2138
    invoke-static {p1}, Lcom/amap/api/col/3sl/d;->b(Lcom/amap/api/col/3sl/d;)Lcom/amap/api/col/3sl/k;

    move-result-object p1

    iget-object v1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    iget-object v1, v1, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {p1, v1}, Lcom/amap/api/col/3sl/k;->a(Lcom/amap/api/location/AMapLocationClientOption;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2139
    invoke-static {p1, v7, v4, v5}, Lcom/amap/api/col/3sl/d;->a(Lcom/amap/api/col/3sl/d;IJ)V

    return-void

    .line 2244
    :pswitch_4
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 2245
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v6, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    const/16 v2, 0x11

    .line 2246
    invoke-static {v1, v2, p1}, Lcom/amap/api/col/3sl/d;->a(Lcom/amap/api/col/3sl/d;ILandroid/os/Bundle;)V

    return-void

    .line 2238
    :pswitch_5
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 2239
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v6, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2240
    invoke-static {v1, v2, p1}, Lcom/amap/api/col/3sl/d;->a(Lcom/amap/api/col/3sl/d;ILandroid/os/Bundle;)V

    return-void

    :pswitch_6
    const-string v0, "handleMessage ACTION_COARSE_LOCATIONSUCCESS"

    iget-object v1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2069
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/location/AMapLocation;

    invoke-static {v1, p1}, Lcom/amap/api/col/3sl/d;->b(Lcom/amap/api/col/3sl/d;Lcom/amap/api/location/AMapLocation;)V

    return-void

    :pswitch_7
    const-string v0, "handleMessage STOP_COARSE_LOCATION"

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2166
    invoke-static {p1}, Lcom/amap/api/col/3sl/d;->c(Lcom/amap/api/col/3sl/d;)Lcom/amap/api/col/3sl/g;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/col/3sl/g;->a()V

    return-void

    :pswitch_8
    const-string v0, "handleMessage START_COARSE_LOCATION"

    .line 2161
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->b()V

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2162
    invoke-static {p1}, Lcom/amap/api/col/3sl/d;->c(Lcom/amap/api/col/3sl/d;)Lcom/amap/api/col/3sl/g;

    move-result-object p1

    iget-object v1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    iget-object v1, v1, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {p1, v1}, Lcom/amap/api/col/3sl/g;->a(Lcom/amap/api/location/AMapLocationClientOption;)V

    return-void

    :pswitch_9
    const-string v0, "handleMessage ACTION_REBOOT_GPS_LOCATION"

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2215
    iget-object p1, p1, Lcom/amap/api/col/3sl/d;->d:Lcom/amap/api/col/3sl/h;

    invoke-virtual {p1}, Lcom/amap/api/col/3sl/h;->f()Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2220
    iget-object p1, p1, Lcom/amap/api/col/3sl/d;->d:Lcom/amap/api/col/3sl/h;

    invoke-virtual {p1}, Lcom/amap/api/col/3sl/h;->a()V

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2221
    iget-object p1, p1, Lcom/amap/api/col/3sl/d;->d:Lcom/amap/api/col/3sl/h;

    iget-object v1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    iget-object v1, v1, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {p1, v1}, Lcom/amap/api/col/3sl/h;->a(Lcom/amap/api/location/AMapLocationClientOption;)V

    :cond_2
    iget-object p1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2223
    invoke-static {p1, v3, v4, v5}, Lcom/amap/api/col/3sl/d;->a(Lcom/amap/api/col/3sl/d;IJ)V

    return-void

    :pswitch_a
    const-string v0, "handleMessage ACTION_DISABLE_BACKGROUND"

    iget-object v1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2206
    invoke-static {v1, p1}, Lcom/amap/api/col/3sl/d;->e(Lcom/amap/api/col/3sl/d;Landroid/os/Message;)V

    return-void

    :pswitch_b
    const-string v0, "handleMessage ACTION_ENABLE_BACKGROUND"

    iget-object v1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2200
    invoke-static {v1, p1}, Lcom/amap/api/col/3sl/d;->d(Lcom/amap/api/col/3sl/d;Landroid/os/Message;)V

    return-void

    :pswitch_c
    const-string v0, "handleMessage SET_OPTION"

    iget-object v1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2180
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/location/AMapLocationClientOption;

    iput-object p1, v1, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2181
    iget-object p1, p1, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2182
    invoke-static {p1}, Lcom/amap/api/col/3sl/d;->j(Lcom/amap/api/col/3sl/d;)V

    :cond_3
    :goto_0
    return-void

    :pswitch_d
    const-string v0, "handleMessage STOP_GPS_LOCATION"

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2170
    iget-object p1, p1, Lcom/amap/api/col/3sl/d;->d:Lcom/amap/api/col/3sl/h;

    invoke-virtual {p1}, Lcom/amap/api/col/3sl/h;->a()V

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2171
    invoke-static {p1, v3}, Lcom/amap/api/col/3sl/d;->a(Lcom/amap/api/col/3sl/d;I)V

    return-void

    :pswitch_e
    const-string v0, "handleMessage START_LBS_LOCATION"

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2145
    invoke-static {p1}, Lcom/amap/api/col/3sl/d;->d(Lcom/amap/api/col/3sl/d;)Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/autonavi/aps/amapapi/utils/j;->m(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 2146
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2147
    invoke-static {p1}, Lcom/amap/api/col/3sl/d;->h(Lcom/amap/api/col/3sl/d;)V

    return-void

    :cond_4
    iget-object p1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2151
    iget-object p1, p1, Lcom/amap/api/col/3sl/d;->d:Lcom/amap/api/col/3sl/h;

    invoke-virtual {p1}, Lcom/amap/api/col/3sl/h;->b()Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    const/16 v1, 0x3f8

    const-wide/16 v2, 0x3e8

    .line 2152
    invoke-static {p1, v1, v2, v3}, Lcom/amap/api/col/3sl/d;->a(Lcom/amap/api/col/3sl/d;IJ)V

    return-void

    :cond_5
    iget-object p1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2156
    invoke-static {p1}, Lcom/amap/api/col/3sl/d;->i(Lcom/amap/api/col/3sl/d;)V

    return-void

    :pswitch_f
    const-string v0, "handleMessage START_GPS_LOCATION"

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2132
    iget-object p1, p1, Lcom/amap/api/col/3sl/d;->d:Lcom/amap/api/col/3sl/h;

    iget-object v1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    iget-object v1, v1, Lcom/amap/api/col/3sl/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {p1, v1}, Lcom/amap/api/col/3sl/h;->a(Lcom/amap/api/location/AMapLocationClientOption;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2133
    invoke-static {p1, v3, v4, v5}, Lcom/amap/api/col/3sl/d;->a(Lcom/amap/api/col/3sl/d;IJ)V

    return-void

    :pswitch_10
    const-string v0, "handleMessage ACTION_SAVE_LAST_LOCATION"

    iget-object v1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2127
    invoke-static {v1, p1}, Lcom/amap/api/col/3sl/d;->c(Lcom/amap/api/col/3sl/d;Landroid/os/Message;)V

    return-void

    :pswitch_11
    const-string v0, "handleMessage REMOVE_LISTENER"

    iget-object v1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2077
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/location/AMapLocationListener;

    invoke-static {v1, p1}, Lcom/amap/api/col/3sl/d;->b(Lcom/amap/api/col/3sl/d;Lcom/amap/api/location/AMapLocationListener;)V

    return-void

    :pswitch_12
    const-string p1, "handleMessage STOP_LOCATION"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    iget-object v1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2087
    invoke-static {v1}, Lcom/amap/api/col/3sl/d;->g(Lcom/amap/api/col/3sl/d;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2088
    invoke-static {v1, v4, v0}, Lcom/amap/api/col/3sl/d;->a(Lcom/amap/api/col/3sl/d;ILandroid/os/Bundle;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    return-void

    :pswitch_13
    :try_start_3
    const-string p1, "handleMessage START_LOCATION"
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    iget-object v1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2082
    invoke-static {v1}, Lcom/amap/api/col/3sl/d;->f(Lcom/amap/api/col/3sl/d;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    const/16 v2, 0xd

    .line 2083
    invoke-static {v1, v2, v0}, Lcom/amap/api/col/3sl/d;->a(Lcom/amap/api/col/3sl/d;ILandroid/os/Bundle;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    move-object v8, v0

    move-object v0, p1

    move-object p1, v8

    goto :goto_1

    :pswitch_14
    :try_start_5
    const-string v0, "handleMessage SET_LISTENER"

    iget-object v1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2073
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/location/AMapLocationListener;

    invoke-static {v1, p1}, Lcom/amap/api/col/3sl/d;->a(Lcom/amap/api/col/3sl/d;Lcom/amap/api/location/AMapLocationListener;)V

    return-void

    :cond_6
    iget-object p1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2097
    invoke-static {p1, v4, v0}, Lcom/amap/api/col/3sl/d;->a(Lcom/amap/api/col/3sl/d;ILandroid/os/Bundle;)V

    const-string v0, "handleMessage DESTROY"

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2099
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/d;->g()V

    return-void

    :cond_7
    const-string v0, "handleMessage ACTION_NETWORK_LOCATIONSUCCESS"

    iget-object v1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2065
    invoke-static {v1, p1}, Lcom/amap/api/col/3sl/d;->b(Lcom/amap/api/col/3sl/d;Landroid/os/Message;)V

    return-void

    :cond_8
    const-string v0, "handleMessage ACTION_GPS_LOCATIONSUCCESS"

    iget-object v1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2061
    invoke-static {v1, p1}, Lcom/amap/api/col/3sl/d;->a(Lcom/amap/api/col/3sl/d;Landroid/os/Message;)V

    return-void

    :cond_9
    const-string v0, "handleMessage ACTION_LBS_LOCATIONSUCCES"

    .line 2056
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    iget-object v1, p0, Lcom/amap/api/col/3sl/d$a;->a:Lcom/amap/api/col/3sl/d;

    .line 2057
    invoke-static {v1, p1}, Lcom/amap/api/col/3sl/d;->a(Lcom/amap/api/col/3sl/d;Landroid/os/Bundle;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    return-void

    :catchall_1
    move-exception p1

    :goto_1
    if-nez v0, :cond_a

    const-string v0, "handleMessage"

    :cond_a
    const-string v1, "AMapLocationManage$MHandlerr"

    .line 2263
    invoke-static {p1, v1, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x3ea
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x3f6
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x3ff
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.class Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$30;
.super Ljava/lang/Object;
.source "WXAMapViewComponent.java"

# interfaces
.implements Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$MapOperationTask;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->setSetting(Lcom/alibaba/fastjson/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

.field final synthetic val$setting:Lcom/alibaba/fastjson/JSONObject;


# direct methods
.method constructor <init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            "this$0",
            "val$setting"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$30;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$30;->val$setting:Lcom/alibaba/fastjson/JSONObject;

    .line 840
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public execute(Lio/dcloud/feature/weex_amap/adapter/WXMapView;)V
    .locals 17
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "mapView"
        }
    .end annotation

    move-object/from16 v0, p0

    iget-object v1, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$30;->val$setting:Lcom/alibaba/fastjson/JSONObject;

    .line 843
    invoke-virtual {v1}, Lcom/alibaba/fastjson/JSONObject;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 845
    :try_start_0
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v5, "enableZoom"

    const-string v6, "showCompass"

    const-string v7, "enableOverlooking"

    const-string v8, "showLocation"

    const-string v9, "enableSatellite"

    const-string v10, "enableTraffic"

    const-string v11, "skew"

    const-string v12, "subkey"

    const-string v13, "rotate"

    const-string v14, "enableBuilding"

    const-string v15, "enableScroll"

    const-string v3, "enableRotate"

    move-object/from16 v16, v1

    const-string v1, "showScale"

    sparse-switch v4, :sswitch_data_0

    goto/16 :goto_1

    :sswitch_0
    :try_start_1
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x6

    goto/16 :goto_2

    :sswitch_1
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x9

    goto/16 :goto_2

    :sswitch_2
    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0xb

    goto/16 :goto_2

    :sswitch_3
    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x2

    goto :goto_2

    :sswitch_4
    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0xc

    goto :goto_2

    :sswitch_5
    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0xd

    goto :goto_2

    :sswitch_6
    invoke-virtual {v2, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x0

    goto :goto_2

    :sswitch_7
    const-string v4, "layerStyle"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x5

    goto :goto_2

    :sswitch_8
    invoke-virtual {v2, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x4

    goto :goto_2

    :sswitch_9
    invoke-virtual {v2, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_2

    :sswitch_a
    invoke-virtual {v2, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0xa

    goto :goto_2

    :sswitch_b
    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x7

    goto :goto_2

    :sswitch_c
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x8

    goto :goto_2

    :sswitch_d
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x3

    goto :goto_2

    :cond_0
    :goto_1
    const/4 v2, -0x1

    :goto_2
    packed-switch v2, :pswitch_data_0

    goto/16 :goto_3

    :pswitch_0
    iget-object v1, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$30;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    iget-object v2, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$30;->val$setting:Lcom/alibaba/fastjson/JSONObject;

    .line 899
    invoke-virtual {v2, v10}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {v1, v2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->setEnableTraffic(Z)V

    goto/16 :goto_3

    :pswitch_1
    iget-object v1, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$30;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    iget-object v2, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$30;->val$setting:Lcom/alibaba/fastjson/JSONObject;

    .line 895
    invoke-virtual {v2, v9}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {v1, v2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->setEnableSatellite(Z)V

    goto/16 :goto_3

    :pswitch_2
    iget-object v1, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$30;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    iget-object v2, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$30;->val$setting:Lcom/alibaba/fastjson/JSONObject;

    .line 891
    invoke-virtual {v2, v7}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {v1, v2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->setOverLookingEnable(Z)V

    goto/16 :goto_3

    :pswitch_3
    iget-object v1, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$30;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    iget-object v2, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$30;->val$setting:Lcom/alibaba/fastjson/JSONObject;

    .line 887
    invoke-virtual {v2, v14}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {v1, v2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->setEnableBuilding(Z)V

    goto/16 :goto_3

    :pswitch_4
    iget-object v1, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$30;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    iget-object v2, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$30;->val$setting:Lcom/alibaba/fastjson/JSONObject;

    .line 883
    invoke-virtual {v2, v6}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {v1, v2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->setCompass(Z)V

    goto/16 :goto_3

    :pswitch_5
    iget-object v1, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$30;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    iget-object v2, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$30;->val$setting:Lcom/alibaba/fastjson/JSONObject;

    .line 879
    invoke-virtual {v2, v3}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {v1, v2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->setRotateEnable(Z)V

    goto :goto_3

    :pswitch_6
    iget-object v1, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$30;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    iget-object v2, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$30;->val$setting:Lcom/alibaba/fastjson/JSONObject;

    .line 875
    invoke-virtual {v2, v15}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {v1, v2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->setScrollEnable(Z)V

    goto :goto_3

    :pswitch_7
    iget-object v1, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$30;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    iget-object v2, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$30;->val$setting:Lcom/alibaba/fastjson/JSONObject;

    .line 871
    invoke-virtual {v2, v5}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {v1, v2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->setZoomEnable(Z)V

    goto :goto_3

    :pswitch_8
    iget-object v1, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$30;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    iget-object v2, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$30;->val$setting:Lcom/alibaba/fastjson/JSONObject;

    const-string v3, "styleId"

    .line 867
    invoke-virtual {v2, v3}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->setLayerStyle(Ljava/lang/String;)V

    goto :goto_3

    :pswitch_9
    iget-object v1, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$30;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    iget-object v2, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$30;->val$setting:Lcom/alibaba/fastjson/JSONObject;

    .line 863
    invoke-virtual {v2, v12}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->setApiKey(Ljava/lang/String;)V

    goto :goto_3

    :pswitch_a
    iget-object v2, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$30;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    iget-object v3, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$30;->val$setting:Lcom/alibaba/fastjson/JSONObject;

    .line 859
    invoke-virtual {v3, v1}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {v2, v1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->showScale(Z)V

    goto :goto_3

    :pswitch_b
    iget-object v1, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$30;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    iget-object v2, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$30;->val$setting:Lcom/alibaba/fastjson/JSONObject;

    .line 855
    invoke-virtual {v2, v8}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {v1, v2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->showMyLocation(Z)V

    goto :goto_3

    :pswitch_c
    iget-object v1, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$30;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    iget-object v2, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$30;->val$setting:Lcom/alibaba/fastjson/JSONObject;

    .line 851
    invoke-virtual {v2, v13}, Lcom/alibaba/fastjson/JSONObject;->getFloatValue(Ljava/lang/String;)F

    move-result v2

    invoke-virtual {v1, v2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->setRotate(F)V

    goto :goto_3

    :pswitch_d
    iget-object v1, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$30;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    iget-object v2, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$30;->val$setting:Lcom/alibaba/fastjson/JSONObject;

    .line 847
    invoke-virtual {v2, v11}, Lcom/alibaba/fastjson/JSONObject;->getFloatValue(Ljava/lang/String;)F

    move-result v2

    invoke-virtual {v1, v2}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->setSkew(F)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catch_0
    move-object/from16 v16, v1

    :catch_1
    nop

    :goto_3
    move-object/from16 v1, v16

    goto/16 :goto_0

    :cond_1
    iget-object v1, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$30;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    const/4 v2, 0x1

    .line 907
    iput-boolean v2, v1, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isSetUpdate:Z

    return-void

    :sswitch_data_0
    .sparse-switch
        -0x72236bb3 -> :sswitch_d
        -0x668a7f42 -> :sswitch_c
        -0x657f75d0 -> :sswitch_b
        -0x40c696a9 -> :sswitch_a
        -0x372522a5 -> :sswitch_9
        -0x3523c7e1 -> :sswitch_8
        -0x381fd20 -> :sswitch_7
        0x35e50a -> :sswitch_6
        0x31beafa -> :sswitch_5
        0x1d4c46f8 -> :sswitch_4
        0x3e8791d2 -> :sswitch_3
        0x4da5c80c -> :sswitch_2
        0x4fca1355 -> :sswitch_1
        0x70db43f6 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_d
        :pswitch_c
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

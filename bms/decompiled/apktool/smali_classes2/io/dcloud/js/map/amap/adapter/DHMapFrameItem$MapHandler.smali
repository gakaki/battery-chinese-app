.class Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;
.super Landroid/os/Handler;
.source "DHMapFrameItem.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "MapHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;


# direct methods
.method public constructor <init>(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;Landroid/os/Looper;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            "this$0",
            "looper"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    .line 546
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "m"
        }
    .end annotation

    .line 559
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    :pswitch_0
    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    .line 565
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-static {v0, p1}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->access$100(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;Ljava/lang/Object;)V

    goto/16 :goto_0

    :pswitch_1
    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    .line 600
    invoke-static {v0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->access$200(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;)Lio/dcloud/js/map/amap/adapter/DHMapView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    .line 601
    invoke-static {v0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->access$200(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;)Lio/dcloud/js/map/amap/adapter/DHMapView;

    move-result-object v0

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {v0, p1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->showZoomControls(Z)V

    goto/16 :goto_0

    :pswitch_2
    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    .line 596
    invoke-static {v0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->access$200(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;)Lio/dcloud/js/map/amap/adapter/DHMapView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    .line 597
    invoke-static {v0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->access$200(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;)Lio/dcloud/js/map/amap/adapter/DHMapView;

    move-result-object v0

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {v0, p1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->setVisible(Z)V

    goto/16 :goto_0

    :pswitch_3
    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    .line 592
    invoke-static {v0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->access$200(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;)Lio/dcloud/js/map/amap/adapter/DHMapView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    .line 593
    invoke-static {v0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->access$200(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;)Lio/dcloud/js/map/amap/adapter/DHMapView;

    move-result-object v0

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->setMapType(I)V

    goto/16 :goto_0

    :pswitch_4
    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    .line 588
    invoke-static {v0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->access$200(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;)Lio/dcloud/js/map/amap/adapter/DHMapView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    .line 589
    invoke-static {v0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->access$200(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;)Lio/dcloud/js/map/amap/adapter/DHMapView;

    move-result-object v0

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {v0, p1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->showUserLocation(Z)V

    goto/16 :goto_0

    :pswitch_5
    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    .line 605
    invoke-static {v0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->access$200(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;)Lio/dcloud/js/map/amap/adapter/DHMapView;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 606
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, [Ljava/lang/Object;

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    .line 607
    invoke-static {v0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->access$200(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;)Lio/dcloud/js/map/amap/adapter/DHMapView;

    move-result-object v0

    const/4 v1, 0x1

    aget-object v1, p1, v1

    check-cast v1, Lio/dcloud/js/map/amap/adapter/MapPoint;

    const/4 v2, 0x0

    aget-object p1, p1, v2

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, v1, p1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->setCenterAndZoom(Lio/dcloud/js/map/amap/adapter/MapPoint;I)V

    goto/16 :goto_0

    :pswitch_6
    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    .line 584
    invoke-static {p1}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->access$200(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;)Lio/dcloud/js/map/amap/adapter/DHMapView;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    .line 585
    invoke-static {p1}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->access$200(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;)Lio/dcloud/js/map/amap/adapter/DHMapView;

    move-result-object p1

    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->clearOverlays()V

    goto :goto_0

    :pswitch_7
    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    .line 580
    invoke-static {v0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->access$200(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;)Lio/dcloud/js/map/amap/adapter/DHMapView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    .line 581
    invoke-static {v0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->access$200(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;)Lio/dcloud/js/map/amap/adapter/DHMapView;

    move-result-object v0

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, p1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->removeOverlay(Ljava/lang/Object;)V

    goto :goto_0

    :pswitch_8
    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    .line 576
    invoke-static {v0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->access$200(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;)Lio/dcloud/js/map/amap/adapter/DHMapView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    .line 577
    invoke-static {v0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->access$200(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;)Lio/dcloud/js/map/amap/adapter/DHMapView;

    move-result-object v0

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, p1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->addOverlay(Ljava/lang/Object;)V

    goto :goto_0

    :pswitch_9
    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    .line 572
    invoke-static {v0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->access$200(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;)Lio/dcloud/js/map/amap/adapter/DHMapView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    .line 573
    invoke-static {v0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->access$200(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;)Lio/dcloud/js/map/amap/adapter/DHMapView;

    move-result-object v0

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lio/dcloud/js/map/amap/adapter/MapPoint;

    invoke-virtual {v0, p1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->setCenter(Lio/dcloud/js/map/amap/adapter/MapPoint;)V

    goto :goto_0

    :pswitch_a
    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    .line 568
    invoke-static {v0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->access$200(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;)Lio/dcloud/js/map/amap/adapter/DHMapView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    .line 569
    invoke-static {v0}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->access$200(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;)Lio/dcloud/js/map/amap/adapter/DHMapView;

    move-result-object v0

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->setZoom(I)V

    goto :goto_0

    .line 561
    :pswitch_b
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lorg/json/JSONArray;

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    .line 562
    invoke-static {v0, p1}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->access$000(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;Lorg/json/JSONArray;)V

    :cond_0
    :goto_0
    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    .line 611
    invoke-static {p1}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->access$200(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;)Lio/dcloud/js/map/amap/adapter/DHMapView;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem$MapHandler;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;

    .line 612
    invoke-static {p1}, Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;->access$200(Lio/dcloud/js/map/amap/adapter/DHMapFrameItem;)Lio/dcloud/js/map/amap/adapter/DHMapView;

    move-result-object p1

    invoke-virtual {p1}, Lio/dcloud/js/map/amap/adapter/DHMapView;->refreshDrawableState()V

    :cond_1
    return-void

    :pswitch_data_0
    .packed-switch 0x0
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
        :pswitch_5
        :pswitch_0
    .end packed-switch
.end method

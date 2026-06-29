.class Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$8;
.super Ljava/lang/Object;
.source "WXAMapViewComponent.java"

# interfaces
.implements Lcom/amap/api/maps/AMap$OnMapTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->initMap()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;


# direct methods
.method constructor <init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$8;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 423
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/MotionEvent;)V
    .locals 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "motionEvent"
        }
    .end annotation

    .line 427
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eq p1, v1, :cond_1

    const/4 v2, 0x2

    if-eq p1, v2, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$8;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 429
    iput-boolean v1, p1, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mDragged:Z

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$8;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 430
    iput-boolean v0, p1, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->isSetUpdate:Z

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$8;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 433
    iget-boolean p1, p1, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mDragged:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$8;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    invoke-virtual {p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->getInstance()Lio/dcloud/feature/uniapp/UniSDKInstance;

    move-result-object p1

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$8;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    invoke-virtual {v1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->getRef()Ljava/lang/String;

    move-result-object v1

    const-string v2, "dragend"

    invoke-virtual {p1, v1, v2}, Lio/dcloud/feature/uniapp/UniSDKInstance;->fireEvent(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$8;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 434
    iput-boolean v0, p1, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->mDragged:Z

    :goto_0
    return-void
.end method

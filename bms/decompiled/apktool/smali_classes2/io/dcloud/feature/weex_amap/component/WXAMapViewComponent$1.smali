.class Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$1;
.super Lio/dcloud/feature/uniapp/layout/UniContentBoxMeasurement;
.source "WXAMapViewComponent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;-><init>(Lio/dcloud/feature/uniapp/UniSDKInstance;Lio/dcloud/feature/uniapp/ui/component/AbsVContainer;Lio/dcloud/feature/uniapp/ui/action/AbsComponentData;)V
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

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$1;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 154
    invoke-direct {p0}, Lio/dcloud/feature/uniapp/layout/UniContentBoxMeasurement;-><init>()V

    return-void
.end method


# virtual methods
.method public layoutAfter(FF)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "computedWidth",
            "computedHeight"
        }
    .end annotation

    return-void
.end method

.method public layoutBefore()V
    .locals 0

    return-void
.end method

.method public measureInternal(FFII)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "width",
            "height",
            "widthMeasureMode",
            "heightMeasureMode"
        }
    .end annotation

    .line 157
    invoke-static {p2}, Lio/dcloud/feature/uniapp/dom/UniCSSConstants;->isUndefined(F)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$1;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    .line 158
    invoke-static {p1}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$000(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)F

    move-result p2

    .line 160
    :cond_0
    iput p2, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$1;->mMeasureHeight:F

    return-void
.end method

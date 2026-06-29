.class Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$4$1;
.super Ljava/lang/Object;
.source "WXAMapViewComponent.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$4;->onMapLoaded()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$4;


# direct methods
.method constructor <init>(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$4;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$1"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$4$1;->this$1:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$4;

    .line 287
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$4$1;->this$1:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$4;

    .line 290
    iget-object v0, v0, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent$4;->this$0:Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;

    invoke-static {v0}, Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;->access$400(Lio/dcloud/feature/weex_amap/component/WXAMapViewComponent;)V

    return-void
.end method

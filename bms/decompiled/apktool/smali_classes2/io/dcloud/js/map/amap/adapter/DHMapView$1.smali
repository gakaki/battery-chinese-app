.class Lio/dcloud/js/map/amap/adapter/DHMapView$1;
.super Ljava/lang/Object;
.source "DHMapView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/js/map/amap/adapter/DHMapView;->dispatchDraw(Landroid/graphics/Canvas;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/js/map/amap/adapter/DHMapView;


# direct methods
.method constructor <init>(Lio/dcloud/js/map/amap/adapter/DHMapView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/js/map/amap/adapter/DHMapView$1;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapView;

    .line 118
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/js/map/amap/adapter/DHMapView$1;->this$0:Lio/dcloud/js/map/amap/adapter/DHMapView;

    .line 121
    invoke-virtual {v0}, Lio/dcloud/js/map/amap/adapter/DHMapView;->invalidate()V

    return-void
.end method

.class Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$14;
.super Ljava/lang/Object;
.source "RouteOverlayInner.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->setShowNaviRouteNameCountMap(Ljava/util/Map;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;

.field final synthetic val$countMap:Ljava/util/Map;


# direct methods
.method constructor <init>(Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;Ljava/util/Map;)V
    .locals 0

    iput-object p1, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$14;->this$0:Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;

    iput-object p2, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$14;->val$countMap:Ljava/util/Map;

    .line 227
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$14;->this$0:Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;

    .line 230
    iget-object v0, v0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mGLOverlay:Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;

    check-cast v0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;

    iget-object v1, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$14;->val$countMap:Ljava/util/Map;

    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->setShowNaviRouteNameCountMap(Ljava/util/Map;)V

    return-void
.end method

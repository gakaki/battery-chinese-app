.class Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$13;
.super Ljava/lang/Object;
.source "RouteOverlayInner.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->setSelectStatus(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;

.field final synthetic val$status:Z


# direct methods
.method constructor <init>(Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;Z)V
    .locals 0

    iput-object p1, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$13;->this$0:Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;

    iput-boolean p2, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$13;->val$status:Z

    .line 213
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$13;->this$0:Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;

    .line 216
    iget-object v0, v0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;->mGLOverlay:Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;

    check-cast v0, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;

    iget-boolean v1, p0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner$13;->val$status:Z

    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/gloverlay/BaseRouteOverlay;->setSelectStatus(Z)V

    return-void
.end method

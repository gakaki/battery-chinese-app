.class Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$MyAnimationListener;
.super Ljava/lang/Object;
.source "ClusterOverlay.java"

# interfaces
.implements Lcom/amap/api/maps/model/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "MyAnimationListener"
.end annotation


# instance fields
.field private mRemoveMarkers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;


# direct methods
.method constructor <init>(Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            "this$0",
            "removeMarkers"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$MyAnimationListener;->this$0:Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay;

    .line 645
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$MyAnimationListener;->mRemoveMarkers:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public onAnimationEnd()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$MyAnimationListener;->mRemoveMarkers:Ljava/util/List;

    .line 656
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;

    .line 657
    invoke-interface {v1}, Lio/dcloud/feature/weex_amap/adapter/marker/IUniMarker;->destroy()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/cluster/ClusterOverlay$MyAnimationListener;->mRemoveMarkers:Ljava/util/List;

    .line 659
    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public onAnimationStart()V
    .locals 0

    return-void
.end method

.class final Lcom/amap/api/col/3l/cl$2;
.super Ljava/lang/Object;
.source "MyLocationOverlay.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/cl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3l/cl;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3l/cl;)V
    .locals 0

    .line 544
    iput-object p1, p0, Lcom/amap/api/col/3l/cl$2;->a:Lcom/amap/api/col/3l/cl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 548
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/cl$2;->a:Lcom/amap/api/col/3l/cl;

    invoke-static {v0}, Lcom/amap/api/col/3l/cl;->b(Lcom/amap/api/col/3l/cl;)Lcom/amap/api/maps/model/Circle;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 549
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/maps/model/LatLng;

    .line 550
    iget-object v0, p0, Lcom/amap/api/col/3l/cl$2;->a:Lcom/amap/api/col/3l/cl;

    invoke-static {v0}, Lcom/amap/api/col/3l/cl;->b(Lcom/amap/api/col/3l/cl;)Lcom/amap/api/maps/model/Circle;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Circle;->setCenter(Lcom/amap/api/maps/model/LatLng;)V

    .line 551
    iget-object v0, p0, Lcom/amap/api/col/3l/cl$2;->a:Lcom/amap/api/col/3l/cl;

    invoke-static {v0}, Lcom/amap/api/col/3l/cl;->c(Lcom/amap/api/col/3l/cl;)Lcom/amap/api/maps/model/Marker;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Marker;->setPosition(Lcom/amap/api/maps/model/LatLng;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 554
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

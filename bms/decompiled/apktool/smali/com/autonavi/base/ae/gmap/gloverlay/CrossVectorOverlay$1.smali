.class Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay$1;
.super Ljava/lang/Object;
.source "CrossVectorOverlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->iniGLOverlay()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;


# direct methods
.method constructor <init>(Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;)V
    .locals 0

    iput-object p1, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay$1;->this$0:Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay$1;->this$0:Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;

    .line 42
    new-instance v1, Lcom/autonavi/base/ae/gmap/gloverlay/GLCrossVector;

    iget v2, v0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->mEngineID:I

    iget-object v3, p0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay$1;->this$0:Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;

    iget-object v3, v3, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->mMapView:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v4

    invoke-direct {v1, v2, v3, v4}, Lcom/autonavi/base/ae/gmap/gloverlay/GLCrossVector;-><init>(ILcom/autonavi/base/amap/api/mapcore/IAMapDelegate;I)V

    iput-object v1, v0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->mGLOverlay:Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlay;

    return-void
.end method

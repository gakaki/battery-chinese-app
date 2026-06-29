.class Lcom/autonavi/base/ae/gmap/GLMapEngine$3;
.super Ljava/lang/Object;
.source "GLMapEngine.java"

# interfaces
.implements Lcom/autonavi/base/ae/gmap/glanimation/AdglMapAnimationMgr$MapAnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/autonavi/base/ae/gmap/GLMapEngine;-><init>(Landroid/content/Context;Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/autonavi/base/ae/gmap/GLMapEngine;


# direct methods
.method constructor <init>(Lcom/autonavi/base/ae/gmap/GLMapEngine;)V
    .locals 0

    iput-object p1, p0, Lcom/autonavi/base/ae/gmap/GLMapEngine$3;->this$0:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    .line 1459
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMapAnimationFinish(Lcom/amap/api/maps/AMap$CancelableCallback;)V
    .locals 1

    iget-object v0, p0, Lcom/autonavi/base/ae/gmap/GLMapEngine$3;->this$0:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    .line 1462
    invoke-static {v0, p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->access$000(Lcom/autonavi/base/ae/gmap/GLMapEngine;Lcom/amap/api/maps/AMap$CancelableCallback;)V

    return-void
.end method

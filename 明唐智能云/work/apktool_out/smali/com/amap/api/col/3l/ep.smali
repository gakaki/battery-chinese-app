.class public final Lcom/amap/api/col/3l/ep;
.super Lcom/amap/api/maps/model/BaseOverlay;
.source "ContourLineOverlay.java"


# instance fields
.field private a:Lcom/amap/api/col/3l/eo;

.field private b:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/amap/api/maps/interfaces/IGlOverlayLayer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/col/3l/eo;Ljava/lang/String;)V
    .locals 0

    .line 20
    invoke-direct {p0, p3}, Lcom/amap/api/maps/model/BaseOverlay;-><init>(Ljava/lang/String;)V

    .line 21
    new-instance p3, Ljava/lang/ref/WeakReference;

    invoke-direct {p3, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p3, p0, Lcom/amap/api/col/3l/ep;->b:Ljava/lang/ref/WeakReference;

    .line 22
    iput-object p2, p0, Lcom/amap/api/col/3l/ep;->a:Lcom/amap/api/col/3l/eo;

    return-void
.end method

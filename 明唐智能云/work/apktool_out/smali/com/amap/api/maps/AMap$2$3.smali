.class final Lcom/amap/api/maps/AMap$2$3;
.super Ljava/lang/Object;
.source "AMap.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/maps/AMap$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/view/ViewGroup;

.field final synthetic b:Lcom/amap/api/maps/AMap$2;


# direct methods
.method constructor <init>(Lcom/amap/api/maps/AMap$2;Landroid/view/ViewGroup;)V
    .locals 0

    .line 2063
    iput-object p1, p0, Lcom/amap/api/maps/AMap$2$3;->b:Lcom/amap/api/maps/AMap$2;

    iput-object p2, p0, Lcom/amap/api/maps/AMap$2$3;->a:Landroid/view/ViewGroup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 2066
    iget-object v0, p0, Lcom/amap/api/maps/AMap$2$3;->b:Lcom/amap/api/maps/AMap$2;

    iget-object v0, v0, Lcom/amap/api/maps/AMap$2;->d:Lcom/amap/api/maps/AMap;

    invoke-static {v0}, Lcom/amap/api/maps/AMap;->a(Lcom/amap/api/maps/AMap;)Lcom/autonavi/amap/mapcore/interfaces/IAMap;

    move-result-object v0

    new-instance v1, Lcom/amap/api/maps/AMap$2$3$1;

    invoke-direct {v1, p0}, Lcom/amap/api/maps/AMap$2$3$1;-><init>(Lcom/amap/api/maps/AMap$2$3;)V

    iget-object v2, p0, Lcom/amap/api/maps/AMap$2$3;->b:Lcom/amap/api/maps/AMap$2;

    iget-object v2, v2, Lcom/amap/api/maps/AMap$2;->b:Lcom/amap/api/maps/AMap$b;

    .line 2084
    invoke-virtual {v2}, Lcom/amap/api/maps/AMap$b;->e()Z

    move-result v2

    .line 2066
    invoke-interface {v0, v1, v2}, Lcom/autonavi/amap/mapcore/interfaces/IAMap;->getMapScreenShot(Lcom/amap/api/maps/AMap$OnMapScreenShotListener;Z)V

    return-void
.end method

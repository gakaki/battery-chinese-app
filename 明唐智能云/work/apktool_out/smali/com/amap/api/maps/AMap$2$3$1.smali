.class final Lcom/amap/api/maps/AMap$2$3$1;
.super Ljava/lang/Object;
.source "AMap.java"

# interfaces
.implements Lcom/amap/api/maps/AMap$OnMapScreenShotListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/maps/AMap$2$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/maps/AMap$2$3;


# direct methods
.method constructor <init>(Lcom/amap/api/maps/AMap$2$3;)V
    .locals 0

    .line 2066
    iput-object p1, p0, Lcom/amap/api/maps/AMap$2$3$1;->a:Lcom/amap/api/maps/AMap$2$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onMapScreenShot(Landroid/graphics/Bitmap;)V
    .locals 0

    return-void
.end method

.method public final onMapScreenShot(Landroid/graphics/Bitmap;I)V
    .locals 2

    .line 2074
    iget-object v0, p0, Lcom/amap/api/maps/AMap$2$3$1;->a:Lcom/amap/api/maps/AMap$2$3;

    iget-object v0, v0, Lcom/amap/api/maps/AMap$2$3;->b:Lcom/amap/api/maps/AMap$2;

    iget-object v1, p0, Lcom/amap/api/maps/AMap$2$3$1;->a:Lcom/amap/api/maps/AMap$2$3;

    iget-object v1, v1, Lcom/amap/api/maps/AMap$2$3;->a:Landroid/view/ViewGroup;

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/maps/AMap$2;->a(Landroid/view/ViewGroup;Landroid/graphics/Bitmap;)V

    .line 2076
    iget-object v0, p0, Lcom/amap/api/maps/AMap$2$3$1;->a:Lcom/amap/api/maps/AMap$2$3;

    iget-object v0, v0, Lcom/amap/api/maps/AMap$2$3;->b:Lcom/amap/api/maps/AMap$2;

    iget-object v0, v0, Lcom/amap/api/maps/AMap$2;->a:Lcom/amap/api/maps/AMap$OnMapSnapshotListener;

    iget-object v1, p0, Lcom/amap/api/maps/AMap$2$3$1;->a:Lcom/amap/api/maps/AMap$2$3;

    iget-object v1, v1, Lcom/amap/api/maps/AMap$2$3;->b:Lcom/amap/api/maps/AMap$2;

    iget-object v1, v1, Lcom/amap/api/maps/AMap$2;->b:Lcom/amap/api/maps/AMap$b;

    invoke-virtual {v1}, Lcom/amap/api/maps/AMap$b;->b()Landroid/graphics/Rect;

    move-result-object v1

    invoke-interface {v0, v1, p1, p2}, Lcom/amap/api/maps/AMap$OnMapSnapshotListener;->onMapTile(Landroid/graphics/Rect;Landroid/graphics/Bitmap;I)V

    .line 2077
    iget-object p1, p0, Lcom/amap/api/maps/AMap$2$3$1;->a:Lcom/amap/api/maps/AMap$2$3;

    iget-object p1, p1, Lcom/amap/api/maps/AMap$2$3;->b:Lcom/amap/api/maps/AMap$2;

    iget-object p1, p1, Lcom/amap/api/maps/AMap$2;->b:Lcom/amap/api/maps/AMap$b;

    invoke-virtual {p1}, Lcom/amap/api/maps/AMap$b;->d()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 2079
    iget-object p1, p0, Lcom/amap/api/maps/AMap$2$3$1;->a:Lcom/amap/api/maps/AMap$2$3;

    iget-object p1, p1, Lcom/amap/api/maps/AMap$2$3;->b:Lcom/amap/api/maps/AMap$2;

    iget-object p1, p1, Lcom/amap/api/maps/AMap$2;->d:Lcom/amap/api/maps/AMap;

    iget-object p2, p0, Lcom/amap/api/maps/AMap$2$3$1;->a:Lcom/amap/api/maps/AMap$2$3;

    iget-object p2, p2, Lcom/amap/api/maps/AMap$2$3;->b:Lcom/amap/api/maps/AMap$2;

    iget-object p2, p2, Lcom/amap/api/maps/AMap$2;->b:Lcom/amap/api/maps/AMap$b;

    iget-object v0, p0, Lcom/amap/api/maps/AMap$2$3$1;->a:Lcom/amap/api/maps/AMap$2$3;

    iget-object v0, v0, Lcom/amap/api/maps/AMap$2$3;->b:Lcom/amap/api/maps/AMap$2;

    iget-object v0, v0, Lcom/amap/api/maps/AMap$2;->a:Lcom/amap/api/maps/AMap$OnMapSnapshotListener;

    iget-object v1, p0, Lcom/amap/api/maps/AMap$2$3$1;->a:Lcom/amap/api/maps/AMap$2$3;

    iget-object v1, v1, Lcom/amap/api/maps/AMap$2$3;->b:Lcom/amap/api/maps/AMap$2;

    iget-object v1, v1, Lcom/amap/api/maps/AMap$2;->c:Ljava/lang/Runnable;

    invoke-static {p1, p2, v0, v1}, Lcom/amap/api/maps/AMap;->a(Lcom/amap/api/maps/AMap;Lcom/amap/api/maps/AMap$b;Lcom/amap/api/maps/AMap$OnMapSnapshotListener;Ljava/lang/Runnable;)V

    return-void

    .line 2081
    :cond_0
    iget-object p1, p0, Lcom/amap/api/maps/AMap$2$3$1;->a:Lcom/amap/api/maps/AMap$2$3;

    iget-object p1, p1, Lcom/amap/api/maps/AMap$2$3;->b:Lcom/amap/api/maps/AMap$2;

    iget-object p1, p1, Lcom/amap/api/maps/AMap$2;->c:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

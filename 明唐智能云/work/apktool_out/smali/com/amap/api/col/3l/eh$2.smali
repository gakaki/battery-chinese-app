.class final Lcom/amap/api/col/3l/eh$2;
.super Ljava/lang/Object;
.source "MapOverlayViewGroup.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3l/eh;->hideInfoWindow()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3l/eh;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3l/eh;)V
    .locals 0

    .line 949
    iput-object p1, p0, Lcom/amap/api/col/3l/eh$2;->a:Lcom/amap/api/col/3l/eh;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 952
    iget-object v0, p0, Lcom/amap/api/col/3l/eh$2;->a:Lcom/amap/api/col/3l/eh;

    invoke-static {v0}, Lcom/amap/api/col/3l/eh;->d(Lcom/amap/api/col/3l/eh;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 953
    iget-object v0, p0, Lcom/amap/api/col/3l/eh$2;->a:Lcom/amap/api/col/3l/eh;

    invoke-static {v0}, Lcom/amap/api/col/3l/eh;->d(Lcom/amap/api/col/3l/eh;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->clearFocus()V

    .line 954
    iget-object v0, p0, Lcom/amap/api/col/3l/eh$2;->a:Lcom/amap/api/col/3l/eh;

    invoke-static {v0}, Lcom/amap/api/col/3l/eh;->d(Lcom/amap/api/col/3l/eh;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/eh;->removeView(Landroid/view/View;)V

    .line 955
    iget-object v0, p0, Lcom/amap/api/col/3l/eh$2;->a:Lcom/amap/api/col/3l/eh;

    invoke-static {v0}, Lcom/amap/api/col/3l/eh;->d(Lcom/amap/api/col/3l/eh;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 956
    invoke-static {v0}, Lcom/amap/api/col/3l/dx;->a(Landroid/graphics/drawable/Drawable;)V

    .line 957
    iget-object v0, p0, Lcom/amap/api/col/3l/eh$2;->a:Lcom/amap/api/col/3l/eh;

    invoke-static {v0}, Lcom/amap/api/col/3l/eh;->e(Lcom/amap/api/col/3l/eh;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-static {v0}, Lcom/amap/api/col/3l/dx;->a(Landroid/graphics/drawable/Drawable;)V

    .line 958
    iget-object v0, p0, Lcom/amap/api/col/3l/eh$2;->a:Lcom/amap/api/col/3l/eh;

    invoke-static {v0}, Lcom/amap/api/col/3l/eh;->f(Lcom/amap/api/col/3l/eh;)Landroid/view/View;

    :cond_0
    return-void
.end method

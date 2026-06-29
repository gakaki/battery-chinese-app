.class final Lcom/amap/api/col/3sl/ei$2;
.super Ljava/lang/Object;
.source "MapOverlayViewGroup.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/ei;->hideInfoWindow()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/ei;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/ei;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/ei$2;->a:Lcom/amap/api/col/3sl/ei;

    .line 949
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei$2;->a:Lcom/amap/api/col/3sl/ei;

    .line 952
    invoke-static {v0}, Lcom/amap/api/col/3sl/ei;->d(Lcom/amap/api/col/3sl/ei;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei$2;->a:Lcom/amap/api/col/3sl/ei;

    .line 953
    invoke-static {v0}, Lcom/amap/api/col/3sl/ei;->d(Lcom/amap/api/col/3sl/ei;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->clearFocus()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei$2;->a:Lcom/amap/api/col/3sl/ei;

    .line 954
    invoke-static {v0}, Lcom/amap/api/col/3sl/ei;->d(Lcom/amap/api/col/3sl/ei;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/ei;->removeView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei$2;->a:Lcom/amap/api/col/3sl/ei;

    .line 955
    invoke-static {v0}, Lcom/amap/api/col/3sl/ei;->d(Lcom/amap/api/col/3sl/ei;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 956
    invoke-static {v0}, Lcom/amap/api/col/3sl/dy;->a(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei$2;->a:Lcom/amap/api/col/3sl/ei;

    .line 957
    invoke-static {v0}, Lcom/amap/api/col/3sl/ei;->e(Lcom/amap/api/col/3sl/ei;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-static {v0}, Lcom/amap/api/col/3sl/dy;->a(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei$2;->a:Lcom/amap/api/col/3sl/ei;

    .line 958
    invoke-static {v0}, Lcom/amap/api/col/3sl/ei;->f(Lcom/amap/api/col/3sl/ei;)Landroid/view/View;

    :cond_0
    return-void
.end method

.class Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$4;
.super Ljava/lang/Object;
.source "RefreshContentWrapper.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;->onLoadingFinish(Lcom/scwang/smartrefresh/layout/api/RefreshKernel;III)Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field lastValue:I

.field final synthetic this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

.field final synthetic val$kernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;


# direct methods
.method constructor <init>(Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;Lcom/scwang/smartrefresh/layout/api/RefreshKernel;)V
    .locals 0

    .line 352
    iput-object p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$4;->this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

    iput-object p2, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$4;->val$kernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 353
    iget-object p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$4;->val$kernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    invoke-interface {p1}, Lcom/scwang/smartrefresh/layout/api/RefreshKernel;->getSpinner()I

    move-result p1

    iput p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$4;->lastValue:I

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 4

    .line 356
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 358
    :try_start_0
    iget-object v0, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$4;->this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

    iget-object v0, v0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;->mScrollableView:Landroid/view/View;

    instance-of v0, v0, Landroid/widget/ListView;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 359
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x13

    if-lt v0, v2, :cond_0

    .line 360
    iget-object v0, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$4;->this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

    iget-object v0, v0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;->mScrollableView:Landroid/view/View;

    check-cast v0, Landroid/widget/ListView;

    iget v1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$4;->lastValue:I

    sub-int v1, p1, v1

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->scrollListBy(I)V

    goto :goto_0

    .line 363
    :cond_0
    iget-object v0, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$4;->this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

    iget-object v0, v0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;->mScrollableView:Landroid/view/View;

    check-cast v0, Landroid/widget/ListView;

    .line 364
    invoke-virtual {v0}, Landroid/widget/ListView;->getFirstVisiblePosition()I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_1

    return-void

    .line 368
    :cond_1
    invoke-virtual {v0, v1}, Landroid/widget/ListView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_2

    return-void

    .line 372
    :cond_2
    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v1

    iget v3, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$4;->lastValue:I

    sub-int v3, p1, v3

    sub-int/2addr v1, v3

    .line 373
    invoke-virtual {v0, v2, v1}, Landroid/widget/ListView;->setSelectionFromTop(II)V

    goto :goto_0

    .line 376
    :cond_3
    iget-object v0, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$4;->this$0:Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;

    iget-object v0, v0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper;->mScrollableView:Landroid/view/View;

    iget v2, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$4;->lastValue:I

    sub-int v2, p1, v2

    invoke-virtual {v0, v1, v2}, Landroid/view/View;->scrollBy(II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 381
    :catchall_0
    :goto_0
    iput p1, p0, Lcom/scwang/smartrefresh/layout/impl/RefreshContentWrapper$4;->lastValue:I

    return-void
.end method

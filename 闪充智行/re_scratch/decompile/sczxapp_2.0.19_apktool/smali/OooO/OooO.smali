.class public final LOooO/OooO;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field public final synthetic OooO00o:Lcom/xtao/barcodescan/view/ViewfinderView;


# direct methods
.method public constructor <init>(Lcom/xtao/barcodescan/view/ViewfinderView;)V
    .locals 0

    .line 1
    iput-object p1, p0, LOooO/OooO;->OooO00o:Lcom/xtao/barcodescan/view/ViewfinderView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 4

    iget-object v0, p0, LOooO/OooO;->OooO00o:Lcom/xtao/barcodescan/view/ViewfinderView;

    .line 1
    iget-boolean v1, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOo0:Z

    if-nez v1, :cond_0

    return-void

    .line 2
    :cond_0
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 3
    iput p1, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOO0O:I

    .line 4
    :try_start_0
    iget-object p1, p0, LOooO/OooO;->OooO00o:Lcom/xtao/barcodescan/view/ViewfinderView;

    .line 5
    iget-object v0, p1, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0oO:Landroid/graphics/Rect;

    .line 6
    iget v1, v0, Landroid/graphics/Rect;->left:I

    add-int/lit8 v1, v1, -0x2

    iget v2, v0, Landroid/graphics/Rect;->top:I

    add-int/lit8 v2, v2, -0x2

    iget v3, v0, Landroid/graphics/Rect;->right:I

    add-int/lit8 v3, v3, 0x2

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    add-int/lit8 v0, v0, 0x2

    invoke-virtual {p1, v1, v2, v3, v0}, Landroid/view/View;->postInvalidate(IIII)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    iget-object p1, p0, LOooO/OooO;->OooO00o:Lcom/xtao/barcodescan/view/ViewfinderView;

    invoke-virtual {p1}, Landroid/view/View;->postInvalidate()V

    return-void
.end method

.class Lio/dcloud/common/core/ui/g$f;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/common/core/ui/g;->b()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lio/dcloud/common/core/ui/g;


# direct methods
.method constructor <init>(Lio/dcloud/common/core/ui/g;)V
    .locals 0

    iput-object p1, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 9

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 2
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->s(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 8
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->b(Lio/dcloud/common/core/ui/g;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lio/dcloud/common/core/ui/g;->b(Lio/dcloud/common/core/ui/g;Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 17
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->b(Lio/dcloud/common/core/ui/g;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "right"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 19
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->d(Lio/dcloud/common/core/ui/g;)I

    move-result v0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 20
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->b(Lio/dcloud/common/core/ui/g;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "left"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 22
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v3

    invoke-static {v0, v3}, Lio/dcloud/common/core/ui/g;->b(Lio/dcloud/common/core/ui/g;Landroid/view/View;)I

    move-result v0

    :goto_0
    neg-int v0, v0

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    const/4 v6, 0x0

    goto/16 :goto_3

    :cond_2
    iget-object v0, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 26
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->s(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    const/4 v3, 0x2

    new-array v4, v3, [I

    new-array v5, v3, [I

    new-array v6, v3, [I

    .line 30
    invoke-virtual {v0, v4}, Landroid/view/View;->getLocationOnScreen([I)V

    iget-object v7, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 31
    invoke-static {v7}, Lio/dcloud/common/core/ui/g;->s(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v7, v5}, Landroid/view/View;->getLocationOnScreen([I)V

    iget-object v7, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 32
    invoke-static {v7}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/view/View;->getLocationOnScreen([I)V

    aget v7, v4, v2

    .line 34
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    add-int/2addr v7, v0

    aget v0, v5, v2

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 35
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->s(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    aget v0, v6, v2

    iget-object v5, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 36
    invoke-static {v5}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v8

    invoke-static {v5, v8}, Lio/dcloud/common/core/ui/g;->b(Lio/dcloud/common/core/ui/g;Landroid/view/View;)I

    move-result v5

    add-int/2addr v0, v5

    aget v5, v6, v2

    aget v4, v4, v2

    if-gt v5, v4, :cond_6

    if-ge v4, v0, :cond_6

    sub-int/2addr v0, v4

    if-lez v0, :cond_4

    iget-object v4, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 41
    invoke-static {v4}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v5

    invoke-static {v4, v5}, Lio/dcloud/common/core/ui/g;->b(Lio/dcloud/common/core/ui/g;Landroid/view/View;)I

    move-result v4

    if-ge v0, v4, :cond_4

    iget-object v4, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 42
    invoke-static {v4}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v5

    invoke-static {v4, v5}, Lio/dcloud/common/core/ui/g;->b(Lio/dcloud/common/core/ui/g;Landroid/view/View;)I

    move-result v4

    div-int/2addr v4, v3

    if-gt v0, v4, :cond_3

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 45
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v3

    invoke-static {v0, v3}, Lio/dcloud/common/core/ui/g;->b(Lio/dcloud/common/core/ui/g;Landroid/view/View;)I

    move-result v0

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 47
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lio/dcloud/common/core/ui/g;->b(Lio/dcloud/common/core/ui/g;Landroid/view/View;)I

    move-result v0

    move v6, v0

    const/4 v0, 0x0

    :goto_2
    const/4 v1, 0x0

    goto/16 :goto_3

    :cond_4
    iget-object v3, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 52
    invoke-static {v3}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v4

    invoke-static {v3, v4}, Lio/dcloud/common/core/ui/g;->b(Lio/dcloud/common/core/ui/g;Landroid/view/View;)I

    move-result v3

    if-ne v0, v3, :cond_5

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 53
    invoke-static {v0, v2, v1}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;ZZ)V

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 54
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->s(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v1

    iget-object v3, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    invoke-static {v3}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v4

    invoke-static {v3, v4}, Lio/dcloud/common/core/ui/g;->b(Lio/dcloud/common/core/ui/g;Landroid/view/View;)I

    move-result v3

    invoke-static {v0, v1, v3}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;Landroid/view/View;I)V

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 55
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1, v2}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;Landroid/view/View;I)V

    .line 56
    invoke-static {v2}, Lio/dcloud/common/core/ui/g;->a(Z)Z

    return-void

    :cond_5
    iget-object v0, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 61
    invoke-static {v0, v1, v1}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;ZZ)V

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 62
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->s(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1, v2}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;Landroid/view/View;I)V

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 63
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v1

    iget-object v3, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    invoke-static {v3}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v4

    invoke-static {v3, v4}, Lio/dcloud/common/core/ui/g;->b(Lio/dcloud/common/core/ui/g;Landroid/view/View;)I

    move-result v3

    neg-int v3, v3

    invoke-static {v0, v1, v3}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;Landroid/view/View;I)V

    .line 64
    invoke-static {v2}, Lio/dcloud/common/core/ui/g;->a(Z)Z

    return-void

    :cond_6
    if-ge v5, v7, :cond_c

    if-gt v7, v0, :cond_c

    sub-int/2addr v7, v5

    if-lez v7, :cond_a

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 72
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v4

    invoke-static {v0, v4}, Lio/dcloud/common/core/ui/g;->b(Lio/dcloud/common/core/ui/g;Landroid/view/View;)I

    move-result v0

    if-ge v7, v0, :cond_a

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 73
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v4

    invoke-static {v0, v4}, Lio/dcloud/common/core/ui/g;->b(Lio/dcloud/common/core/ui/g;Landroid/view/View;)I

    move-result v0

    div-int/2addr v0, v3

    if-gt v7, v0, :cond_7

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 76
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->d(Lio/dcloud/common/core/ui/g;)I

    move-result v0

    goto/16 :goto_1

    :cond_7
    iget-object v0, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 78
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lio/dcloud/common/core/ui/g;->b(Lio/dcloud/common/core/ui/g;Landroid/view/View;)I

    move-result v0

    neg-int v0, v0

    iget-object v1, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 79
    invoke-static {v1}, Lio/dcloud/common/core/ui/g;->d(Lio/dcloud/common/core/ui/g;)I

    move-result v1

    iget-object v3, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    invoke-static {v3}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v4

    invoke-static {v3, v4}, Lio/dcloud/common/core/ui/g;->b(Lio/dcloud/common/core/ui/g;Landroid/view/View;)I

    move-result v3

    sub-int/2addr v1, v3

    move v6, v0

    move v0, v1

    goto/16 :goto_2

    :goto_3
    iget-object v2, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 106
    invoke-static {v2}, Lio/dcloud/common/core/ui/g;->s(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v3

    invoke-static {v2, v3}, Lio/dcloud/common/core/ui/g;->c(Lio/dcloud/common/core/ui/g;Landroid/view/View;)I

    move-result v5

    if-eqz v5, :cond_8

    iget-object v3, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 108
    invoke-static {v3}, Lio/dcloud/common/core/ui/g;->s(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v4

    const/4 v8, 0x1

    move v7, v1

    invoke-static/range {v3 .. v8}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;Landroid/view/View;IIZZ)Lio/dcloud/nineoldandroids/animation/ValueAnimator;

    move-result-object v2

    if-eqz v2, :cond_8

    .line 110
    invoke-virtual {v2}, Lio/dcloud/nineoldandroids/animation/ValueAnimator;->start()V

    :cond_8
    iget-object v2, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 113
    invoke-static {v2}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v3

    invoke-static {v2, v3}, Lio/dcloud/common/core/ui/g;->c(Lio/dcloud/common/core/ui/g;Landroid/view/View;)I

    move-result v5

    iget-object v3, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 114
    invoke-static {v3}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v4

    const/4 v8, 0x1

    move v6, v0

    move v7, v1

    invoke-static/range {v3 .. v8}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;Landroid/view/View;IIZZ)Lio/dcloud/nineoldandroids/animation/ValueAnimator;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 116
    invoke-virtual {v0}, Lio/dcloud/nineoldandroids/animation/ValueAnimator;->start()V

    :cond_9
    return-void

    :cond_a
    iget-object v0, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 117
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v3

    invoke-static {v0, v3}, Lio/dcloud/common/core/ui/g;->b(Lio/dcloud/common/core/ui/g;Landroid/view/View;)I

    move-result v0

    if-ne v7, v0, :cond_b

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 118
    invoke-static {v0, v2, v1}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;ZZ)V

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 119
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->s(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v1

    iget-object v3, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    invoke-static {v3}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v4

    invoke-static {v3, v4}, Lio/dcloud/common/core/ui/g;->b(Lio/dcloud/common/core/ui/g;Landroid/view/View;)I

    move-result v3

    neg-int v3, v3

    invoke-static {v0, v1, v3}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;Landroid/view/View;I)V

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 120
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v1

    iget-object v3, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    invoke-static {v3}, Lio/dcloud/common/core/ui/g;->d(Lio/dcloud/common/core/ui/g;)I

    move-result v3

    iget-object v4, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    invoke-static {v4}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v5

    invoke-static {v4, v5}, Lio/dcloud/common/core/ui/g;->b(Lio/dcloud/common/core/ui/g;Landroid/view/View;)I

    move-result v4

    sub-int/2addr v3, v4

    invoke-static {v0, v1, v3}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;Landroid/view/View;I)V

    .line 121
    invoke-static {v2}, Lio/dcloud/common/core/ui/g;->a(Z)Z

    return-void

    :cond_b
    iget-object v0, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 126
    invoke-static {v0, v1, v1}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;ZZ)V

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 127
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->s(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1, v2}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;Landroid/view/View;I)V

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 128
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v1

    iget-object v3, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    invoke-static {v3}, Lio/dcloud/common/core/ui/g;->d(Lio/dcloud/common/core/ui/g;)I

    move-result v3

    invoke-static {v0, v1, v3}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;Landroid/view/View;I)V

    .line 129
    invoke-static {v2}, Lio/dcloud/common/core/ui/g;->a(Z)Z

    return-void

    :cond_c
    iget-object v0, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 133
    invoke-static {v0, v1, v1}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;ZZ)V

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 134
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->s(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1, v2}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;Landroid/view/View;I)V

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    .line 135
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v1

    iget-object v3, p0, Lio/dcloud/common/core/ui/g$f;->a:Lio/dcloud/common/core/ui/g;

    invoke-static {v3}, Lio/dcloud/common/core/ui/g;->d(Lio/dcloud/common/core/ui/g;)I

    move-result v3

    invoke-static {v0, v1, v3}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;Landroid/view/View;I)V

    .line 136
    invoke-static {v2}, Lio/dcloud/common/core/ui/g;->a(Z)Z

    return-void
.end method

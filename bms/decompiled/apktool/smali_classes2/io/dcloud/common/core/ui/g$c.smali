.class Lio/dcloud/common/core/ui/g$c;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/common/core/ui/g;->a()V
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

    iput-object p1, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 7

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 2
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->s(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 7
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->b(Lio/dcloud/common/core/ui/g;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lio/dcloud/common/core/ui/g;->b(Lio/dcloud/common/core/ui/g;Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "bounce"

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 9
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->t(Lio/dcloud/common/core/ui/g;)I

    move-result v0

    iget-object v5, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 10
    invoke-static {v5}, Lio/dcloud/common/core/ui/g;->q(Lio/dcloud/common/core/ui/g;)I

    move-result v5

    iget-object v6, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 11
    invoke-static {v6}, Lio/dcloud/common/core/ui/g;->e(Lio/dcloud/common/core/ui/g;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 13
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->c(Lio/dcloud/common/core/ui/g;)I

    move-result v0

    iget-object v2, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 14
    invoke-static {v2}, Lio/dcloud/common/core/ui/g;->r(Lio/dcloud/common/core/ui/g;)I

    move-result v2

    iget-object v3, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 15
    invoke-static {v3, v1}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_0

    :cond_0
    move v4, v0

    move v0, v5

    goto/16 :goto_3

    :cond_1
    iget-object v0, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 18
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->e(Lio/dcloud/common/core/ui/g;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 20
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->c(Lio/dcloud/common/core/ui/g;)I

    move-result v0

    iget-object v2, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 21
    invoke-static {v2}, Lio/dcloud/common/core/ui/g;->r(Lio/dcloud/common/core/ui/g;)I

    move-result v2

    iget-object v3, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 22
    invoke-static {v3, v1}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;Ljava/lang/String;)Ljava/lang/String;

    :goto_0
    move v4, v0

    move v0, v2

    :goto_1
    const/4 v3, 0x0

    goto/16 :goto_3

    :cond_2
    iget-object v0, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 25
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->d(Lio/dcloud/common/core/ui/g;)I

    move-result v0

    iget-object v1, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 26
    invoke-static {v1}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v2

    invoke-static {v1, v2}, Lio/dcloud/common/core/ui/g;->c(Lio/dcloud/common/core/ui/g;Landroid/view/View;)I

    move-result v1

    iget-object v2, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 27
    invoke-static {v2}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v5

    invoke-static {v2, v5}, Lio/dcloud/common/core/ui/g;->b(Lio/dcloud/common/core/ui/g;Landroid/view/View;)I

    move-result v2

    add-int/2addr v2, v1

    iget-object v5, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 28
    invoke-static {v5}, Lio/dcloud/common/core/ui/g;->s(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v6

    invoke-static {v5, v6}, Lio/dcloud/common/core/ui/g;->c(Lio/dcloud/common/core/ui/g;Landroid/view/View;)I

    iget-object v5, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 29
    invoke-static {v5}, Lio/dcloud/common/core/ui/g;->s(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    iget-object v5, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 32
    invoke-static {v5}, Lio/dcloud/common/core/ui/g;->s(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v5

    iget-object v6, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    invoke-static {v6}, Lio/dcloud/common/core/ui/g;->d(Lio/dcloud/common/core/ui/g;)I

    move-result v6

    if-ge v5, v6, :cond_7

    .line 33
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iget-object v1, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 34
    invoke-static {v1}, Lio/dcloud/common/core/ui/g;->s(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 35
    iget v1, v0, Landroid/graphics/Rect;->right:I

    iget v2, v0, Landroid/graphics/Rect;->left:I

    sub-int/2addr v1, v2

    iget-object v2, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 36
    invoke-static {v2}, Lio/dcloud/common/core/ui/g;->s(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    .line 38
    iget v5, v0, Landroid/graphics/Rect;->left:I

    if-nez v5, :cond_4

    if-gt v1, v2, :cond_3

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 41
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->t(Lio/dcloud/common/core/ui/g;)I

    move-result v4

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 42
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->q(Lio/dcloud/common/core/ui/g;)I

    move-result v0

    goto/16 :goto_3

    :cond_3
    iget-object v0, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 44
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->c(Lio/dcloud/common/core/ui/g;)I

    move-result v0

    iget-object v1, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 45
    invoke-static {v1}, Lio/dcloud/common/core/ui/g;->r(Lio/dcloud/common/core/ui/g;)I

    move-result v1

    :goto_2
    move v4, v0

    move v0, v1

    goto/16 :goto_1

    :cond_4
    iget-object v5, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 49
    invoke-static {v5}, Lio/dcloud/common/core/ui/g;->d(Lio/dcloud/common/core/ui/g;)I

    move-result v5

    iget v0, v0, Landroid/graphics/Rect;->right:I

    if-ne v5, v0, :cond_6

    if-gt v1, v2, :cond_5

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 52
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->t(Lio/dcloud/common/core/ui/g;)I

    move-result v4

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 53
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->q(Lio/dcloud/common/core/ui/g;)I

    move-result v0

    goto/16 :goto_3

    :cond_5
    iget-object v0, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 55
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->c(Lio/dcloud/common/core/ui/g;)I

    move-result v0

    iget-object v1, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 56
    invoke-static {v1}, Lio/dcloud/common/core/ui/g;->r(Lio/dcloud/common/core/ui/g;)I

    move-result v1

    goto :goto_2

    :cond_6
    const/4 v0, 0x0

    goto/16 :goto_1

    :cond_7
    if-gtz v1, :cond_b

    if-lez v2, :cond_b

    if-lez v2, :cond_9

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 65
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lio/dcloud/common/core/ui/g;->b(Lio/dcloud/common/core/ui/g;Landroid/view/View;)I

    move-result v0

    if-ge v2, v0, :cond_9

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 66
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lio/dcloud/common/core/ui/g;->b(Lio/dcloud/common/core/ui/g;Landroid/view/View;)I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    if-lt v2, v0, :cond_8

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 68
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->t(Lio/dcloud/common/core/ui/g;)I

    move-result v4

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 69
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->q(Lio/dcloud/common/core/ui/g;)I

    move-result v0

    goto/16 :goto_3

    :cond_8
    iget-object v0, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 71
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->c(Lio/dcloud/common/core/ui/g;)I

    move-result v0

    iget-object v1, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 72
    invoke-static {v1}, Lio/dcloud/common/core/ui/g;->r(Lio/dcloud/common/core/ui/g;)I

    move-result v1

    goto :goto_2

    :cond_9
    iget-object v0, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 76
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v1

    invoke-static {v0, v1}, Lio/dcloud/common/core/ui/g;->b(Lio/dcloud/common/core/ui/g;Landroid/view/View;)I

    move-result v0

    if-ne v2, v0, :cond_a

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 77
    invoke-static {v0, v3}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;Z)V

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 78
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->s(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    invoke-static {v2}, Lio/dcloud/common/core/ui/g;->t(Lio/dcloud/common/core/ui/g;)I

    move-result v2

    invoke-static {v0, v1, v2}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;Landroid/view/View;I)V

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 79
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    invoke-static {v2}, Lio/dcloud/common/core/ui/g;->q(Lio/dcloud/common/core/ui/g;)I

    move-result v2

    invoke-static {v0, v1, v2}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;Landroid/view/View;I)V

    .line 80
    invoke-static {v4}, Lio/dcloud/common/core/ui/g;->a(Z)Z

    return-void

    :cond_a
    iget-object v0, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 85
    invoke-static {v0, v4}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;Z)V

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 86
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->s(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    invoke-static {v2}, Lio/dcloud/common/core/ui/g;->c(Lio/dcloud/common/core/ui/g;)I

    move-result v2

    invoke-static {v0, v1, v2}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;Landroid/view/View;I)V

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 87
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    invoke-static {v2}, Lio/dcloud/common/core/ui/g;->r(Lio/dcloud/common/core/ui/g;)I

    move-result v2

    invoke-static {v0, v1, v2}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;Landroid/view/View;I)V

    .line 88
    invoke-static {v4}, Lio/dcloud/common/core/ui/g;->a(Z)Z

    return-void

    :cond_b
    if-ge v1, v0, :cond_11

    if-gt v0, v2, :cond_11

    sub-int/2addr v0, v1

    if-lez v0, :cond_f

    iget-object v1, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 96
    invoke-static {v1}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v2

    invoke-static {v1, v2}, Lio/dcloud/common/core/ui/g;->b(Lio/dcloud/common/core/ui/g;Landroid/view/View;)I

    move-result v1

    if-ge v0, v1, :cond_f

    iget-object v1, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 97
    invoke-static {v1}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v2

    invoke-static {v1, v2}, Lio/dcloud/common/core/ui/g;->b(Lio/dcloud/common/core/ui/g;Landroid/view/View;)I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    if-lt v0, v1, :cond_c

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 99
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->t(Lio/dcloud/common/core/ui/g;)I

    move-result v4

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 100
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->q(Lio/dcloud/common/core/ui/g;)I

    move-result v0

    goto :goto_3

    :cond_c
    iget-object v0, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 102
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->c(Lio/dcloud/common/core/ui/g;)I

    move-result v0

    iget-object v1, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 103
    invoke-static {v1}, Lio/dcloud/common/core/ui/g;->r(Lio/dcloud/common/core/ui/g;)I

    move-result v1

    goto/16 :goto_2

    :goto_3
    iget-object v1, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 132
    invoke-static {v1}, Lio/dcloud/common/core/ui/g;->s(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v2

    invoke-static {v1, v2}, Lio/dcloud/common/core/ui/g;->c(Lio/dcloud/common/core/ui/g;Landroid/view/View;)I

    move-result v1

    iget-object v2, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 133
    invoke-static {v2}, Lio/dcloud/common/core/ui/g;->s(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v5

    invoke-static {v2, v5, v1, v4, v3}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;Landroid/view/View;IIZ)Lio/dcloud/nineoldandroids/animation/ValueAnimator;

    move-result-object v1

    if-eqz v1, :cond_d

    .line 135
    invoke-virtual {v1}, Lio/dcloud/nineoldandroids/animation/ValueAnimator;->start()V

    :cond_d
    iget-object v1, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 137
    invoke-static {v1}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v2

    invoke-static {v1, v2}, Lio/dcloud/common/core/ui/g;->c(Lio/dcloud/common/core/ui/g;Landroid/view/View;)I

    move-result v1

    iget-object v2, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 138
    invoke-static {v2}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_e

    iget-object v2, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 139
    invoke-static {v2}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v4

    invoke-static {v2, v4, v1, v0, v3}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;Landroid/view/View;IIZ)Lio/dcloud/nineoldandroids/animation/ValueAnimator;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 141
    invoke-virtual {v0}, Lio/dcloud/nineoldandroids/animation/ValueAnimator;->start()V

    :cond_e
    return-void

    :cond_f
    iget-object v1, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 142
    invoke-static {v1}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v2

    invoke-static {v1, v2}, Lio/dcloud/common/core/ui/g;->b(Lio/dcloud/common/core/ui/g;Landroid/view/View;)I

    move-result v1

    if-ne v0, v1, :cond_10

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 143
    invoke-static {v0, v3}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;Z)V

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 144
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->s(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    invoke-static {v2}, Lio/dcloud/common/core/ui/g;->t(Lio/dcloud/common/core/ui/g;)I

    move-result v2

    invoke-static {v0, v1, v2}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;Landroid/view/View;I)V

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 145
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    invoke-static {v2}, Lio/dcloud/common/core/ui/g;->q(Lio/dcloud/common/core/ui/g;)I

    move-result v2

    invoke-static {v0, v1, v2}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;Landroid/view/View;I)V

    .line 146
    invoke-static {v4}, Lio/dcloud/common/core/ui/g;->a(Z)Z

    return-void

    :cond_10
    iget-object v0, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 151
    invoke-static {v0, v4}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;Z)V

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 152
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->s(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    invoke-static {v2}, Lio/dcloud/common/core/ui/g;->c(Lio/dcloud/common/core/ui/g;)I

    move-result v2

    invoke-static {v0, v1, v2}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;Landroid/view/View;I)V

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 153
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    invoke-static {v2}, Lio/dcloud/common/core/ui/g;->r(Lio/dcloud/common/core/ui/g;)I

    move-result v2

    invoke-static {v0, v1, v2}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;Landroid/view/View;I)V

    .line 154
    invoke-static {v4}, Lio/dcloud/common/core/ui/g;->a(Z)Z

    return-void

    :cond_11
    iget-object v0, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 158
    invoke-static {v0, v4}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;Z)V

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 159
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->s(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    invoke-static {v2}, Lio/dcloud/common/core/ui/g;->c(Lio/dcloud/common/core/ui/g;)I

    move-result v2

    invoke-static {v0, v1, v2}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;Landroid/view/View;I)V

    iget-object v0, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    .line 160
    invoke-static {v0}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;)Landroid/view/View;

    move-result-object v1

    iget-object v2, p0, Lio/dcloud/common/core/ui/g$c;->a:Lio/dcloud/common/core/ui/g;

    invoke-static {v2}, Lio/dcloud/common/core/ui/g;->r(Lio/dcloud/common/core/ui/g;)I

    move-result v2

    invoke-static {v0, v1, v2}, Lio/dcloud/common/core/ui/g;->a(Lio/dcloud/common/core/ui/g;Landroid/view/View;I)V

    .line 161
    invoke-static {v4}, Lio/dcloud/common/core/ui/g;->a(Z)Z

    return-void
.end method

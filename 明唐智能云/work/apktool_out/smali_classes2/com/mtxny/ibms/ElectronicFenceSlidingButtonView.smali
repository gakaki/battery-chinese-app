.class public Lcom/mtxny/ibms/ElectronicFenceSlidingButtonView;
.super Landroid/widget/HorizontalScrollView;
.source "ElectronicFenceSlidingButtonView.java"


# instance fields
.field private first:Ljava/lang/Boolean;

.field private lScrollWidth:I

.field private lTextView_Delete:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 22
    invoke-direct {p0, p1, v0}, Lcom/mtxny/ibms/ElectronicFenceSlidingButtonView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 26
    invoke-direct {p0, p1, p2, v0}, Lcom/mtxny/ibms/ElectronicFenceSlidingButtonView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 18
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceSlidingButtonView;->first:Ljava/lang/Boolean;

    const/4 p1, 0x2

    .line 32
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/ElectronicFenceSlidingButtonView;->setOverScrollMode(I)V

    return-void
.end method


# virtual methods
.method public changeScrollx()V
    .locals 4

    .line 78
    invoke-virtual {p0}, Lcom/mtxny/ibms/ElectronicFenceSlidingButtonView;->getScrollX()I

    move-result v0

    iget v1, p0, Lcom/mtxny/ibms/ElectronicFenceSlidingButtonView;->lScrollWidth:I

    div-int/lit8 v2, v1, 0x2

    const/4 v3, 0x0

    if-lt v0, v2, :cond_0

    .line 80
    invoke-virtual {p0, v1, v3}, Lcom/mtxny/ibms/ElectronicFenceSlidingButtonView;->smoothScrollTo(II)V

    goto :goto_0

    .line 83
    :cond_0
    invoke-virtual {p0, v3, v3}, Lcom/mtxny/ibms/ElectronicFenceSlidingButtonView;->smoothScrollTo(II)V

    :goto_0
    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 46
    invoke-super/range {p0 .. p5}, Landroid/widget/HorizontalScrollView;->onLayout(ZIIII)V

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 49
    invoke-virtual {p0, p1, p1}, Lcom/mtxny/ibms/ElectronicFenceSlidingButtonView;->scrollTo(II)V

    :cond_0
    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 37
    invoke-super {p0, p1, p2}, Landroid/widget/HorizontalScrollView;->onMeasure(II)V

    const p1, 0x7f090341

    .line 38
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/ElectronicFenceSlidingButtonView;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceSlidingButtonView;->lTextView_Delete:Landroid/widget/TextView;

    .line 41
    invoke-virtual {p1}, Landroid/widget/TextView;->getMeasuredWidth()I

    move-result p1

    iput p1, p0, Lcom/mtxny/ibms/ElectronicFenceSlidingButtonView;->lScrollWidth:I

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 62
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/4 v2, 0x3

    if-eq v0, v2, :cond_0

    .line 70
    invoke-super {p0, p1}, Landroid/widget/HorizontalScrollView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 65
    :cond_0
    invoke-virtual {p0}, Lcom/mtxny/ibms/ElectronicFenceSlidingButtonView;->changeScrollx()V

    return v1
.end method

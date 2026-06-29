.class public Lcom/mtxny/ibms/widget/CustomFooter;
.super Landroid/widget/LinearLayout;
.source "CustomFooter.java"

# interfaces
.implements Lcom/scwang/smartrefresh/layout/api/RefreshFooter;


# instance fields
.field private linearLayout:Landroid/widget/LinearLayout;

.field private mAnimView:Landroid/widget/ImageView;

.field private textView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 33
    invoke-direct {p0, p1, v0}, Lcom/mtxny/ibms/widget/CustomFooter;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3

    const/4 v0, 0x0

    .line 38
    invoke-direct {p0, p1, p2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 p2, 0x11

    .line 39
    invoke-virtual {p0, p2}, Lcom/mtxny/ibms/widget/CustomFooter;->setGravity(I)V

    const-string p2, "#fff0f0f0"

    .line 41
    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p0, p2}, Lcom/mtxny/ibms/widget/CustomFooter;->setBackgroundColor(I)V

    .line 44
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/mtxny/ibms/widget/CustomFooter;->linearLayout:Landroid/widget/LinearLayout;

    const/16 v1, 0x10

    .line 45
    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 46
    iget-object p2, p0, Lcom/mtxny/ibms/widget/CustomFooter;->linearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 48
    new-instance p2, Landroid/widget/ImageView;

    invoke-direct {p2, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/mtxny/ibms/widget/CustomFooter;->mAnimView:Landroid/widget/ImageView;

    const v0, 0x7f080068

    .line 49
    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 50
    iget-object p2, p0, Lcom/mtxny/ibms/widget/CustomFooter;->linearLayout:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/mtxny/ibms/widget/CustomFooter;->mAnimView:Landroid/widget/ImageView;

    const/high16 v1, 0x41c00000    # 24.0f

    invoke-static {v1}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;->dp2px(F)I

    move-result v2

    invoke-static {v1}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;->dp2px(F)I

    move-result v1

    invoke-virtual {p2, v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    .line 52
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/mtxny/ibms/widget/CustomFooter;->textView:Landroid/widget/TextView;

    const v0, 0x7f0f0249

    .line 53
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 54
    iget-object p2, p0, Lcom/mtxny/ibms/widget/CustomFooter;->textView:Landroid/widget/TextView;

    const-string v0, "#999999"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 55
    iget-object p2, p0, Lcom/mtxny/ibms/widget/CustomFooter;->textView:Landroid/widget/TextView;

    const/high16 v0, 0x41500000    # 13.0f

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 56
    iget-object p2, p0, Lcom/mtxny/ibms/widget/CustomFooter;->linearLayout:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/mtxny/ibms/widget/CustomFooter;->textView:Landroid/widget/TextView;

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 58
    iget-object p2, p0, Lcom/mtxny/ibms/widget/CustomFooter;->linearLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p0, p2}, Lcom/mtxny/ibms/widget/CustomFooter;->addView(Landroid/view/View;)V

    const/high16 p2, 0x42480000    # 50.0f

    .line 60
    invoke-static {p2}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;->dp2px(F)I

    move-result p2

    invoke-virtual {p0, p2}, Lcom/mtxny/ibms/widget/CustomFooter;->setMinimumHeight(I)V

    .line 63
    iget-object p2, p0, Lcom/mtxny/ibms/widget/CustomFooter;->mAnimView:Landroid/widget/ImageView;

    invoke-virtual {p2}, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    check-cast p2, Landroid/graphics/drawable/AnimationDrawable;

    .line 65
    invoke-virtual {p2}, Landroid/graphics/drawable/AnimationDrawable;->isRunning()Z

    move-result v0

    if-nez v0, :cond_0

    .line 67
    invoke-virtual {p2}, Landroid/graphics/drawable/AnimationDrawable;->start()V

    :cond_0
    const p2, 0x7f010023

    .line 70
    invoke-static {p1, p2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object p1

    .line 71
    iget-object p2, p0, Lcom/mtxny/ibms/widget/CustomFooter;->textView:Landroid/widget/TextView;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method


# virtual methods
.method public getSpinnerStyle()Lcom/scwang/smartrefresh/layout/constant/SpinnerStyle;
    .locals 1

    .line 82
    sget-object v0, Lcom/scwang/smartrefresh/layout/constant/SpinnerStyle;->Translate:Lcom/scwang/smartrefresh/layout/constant/SpinnerStyle;

    return-object v0
.end method

.method public getView()Landroid/view/View;
    .locals 0

    return-object p0
.end method

.method public isSupportHorizontalDrag()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public onFinish(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;Z)I
    .locals 0

    const/16 p1, 0x1f4

    return p1
.end method

.method public onHorizontalDrag(FII)V
    .locals 0

    return-void
.end method

.method public onInitialized(Lcom/scwang/smartrefresh/layout/api/RefreshKernel;II)V
    .locals 0

    return-void
.end method

.method public onPullReleasing(FIII)V
    .locals 0

    return-void
.end method

.method public onPullingUp(FIII)V
    .locals 0

    return-void
.end method

.method public onStartAnimator(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;II)V
    .locals 0

    return-void
.end method

.method public onStateChanged(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;Lcom/scwang/smartrefresh/layout/constant/RefreshState;Lcom/scwang/smartrefresh/layout/constant/RefreshState;)V
    .locals 0

    return-void
.end method

.method public setLoadmoreFinished(Z)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public varargs setPrimaryColors([I)V
    .locals 0

    return-void
.end method

.class public Lcom/zyao89/view/zloading/ZLoadingView;
.super Landroid/widget/ImageView;
.source "ZLoadingView.java"


# instance fields
.field protected mZLoadingBuilder:Lcom/zyao89/view/zloading/ZLoadingBuilder;

.field private mZLoadingDrawable:Lcom/zyao89/view/zloading/ZLoadingDrawable;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 24
    invoke-direct {p0, p1, v0}, Lcom/zyao89/view/zloading/ZLoadingView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, -0x1

    .line 29
    invoke-direct {p0, p1, p2, v0}, Lcom/zyao89/view/zloading/ZLoadingView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 35
    invoke-direct {p0, p1, p2}, Lcom/zyao89/view/zloading/ZLoadingView;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 41
    :try_start_0
    sget-object v0, Lcom/zyao89/view/zloading/R$styleable;->ZLoadingView:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 42
    sget p2, Lcom/zyao89/view/zloading/R$styleable;->ZLoadingView_z_type:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    .line 43
    sget v0, Lcom/zyao89/view/zloading/R$styleable;->ZLoadingView_z_color:I

    const/high16 v1, -0x1000000

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    .line 44
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 45
    invoke-static {}, Lcom/zyao89/view/zloading/Z_TYPE;->values()[Lcom/zyao89/view/zloading/Z_TYPE;

    move-result-object p1

    aget-object p1, p1, p2

    invoke-virtual {p0, p1}, Lcom/zyao89/view/zloading/ZLoadingView;->setLoadingBuilder(Lcom/zyao89/view/zloading/Z_TYPE;)V

    .line 46
    invoke-virtual {p0, v0}, Lcom/zyao89/view/zloading/ZLoadingView;->setColorFilter(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 48
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private startAnimation()V
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingView;->mZLoadingDrawable:Lcom/zyao89/view/zloading/ZLoadingDrawable;

    if-eqz v0, :cond_0

    .line 86
    invoke-virtual {v0}, Lcom/zyao89/view/zloading/ZLoadingDrawable;->start()V

    :cond_0
    return-void
.end method

.method private stopAnimation()V
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingView;->mZLoadingDrawable:Lcom/zyao89/view/zloading/ZLoadingDrawable;

    if-eqz v0, :cond_0

    .line 92
    invoke-virtual {v0}, Lcom/zyao89/view/zloading/ZLoadingDrawable;->stop()V

    :cond_0
    return-void
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 0

    .line 62
    invoke-super {p0}, Landroid/widget/ImageView;->onAttachedToWindow()V

    .line 63
    invoke-direct {p0}, Lcom/zyao89/view/zloading/ZLoadingView;->startAnimation()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 0

    .line 68
    invoke-super {p0}, Landroid/widget/ImageView;->onDetachedFromWindow()V

    .line 69
    invoke-direct {p0}, Lcom/zyao89/view/zloading/ZLoadingView;->stopAnimation()V

    return-void
.end method

.method protected onVisibilityChanged(Landroid/view/View;I)V
    .locals 0

    .line 75
    invoke-super {p0, p1, p2}, Landroid/widget/ImageView;->onVisibilityChanged(Landroid/view/View;I)V

    if-nez p2, :cond_0

    .line 76
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/ZLoadingView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_1

    .line 78
    invoke-direct {p0}, Lcom/zyao89/view/zloading/ZLoadingView;->startAnimation()V

    goto :goto_1

    .line 80
    :cond_1
    invoke-direct {p0}, Lcom/zyao89/view/zloading/ZLoadingView;->stopAnimation()V

    :goto_1
    return-void
.end method

.method public setLoadingBuilder(Lcom/zyao89/view/zloading/Z_TYPE;)V
    .locals 1

    .line 54
    invoke-virtual {p1}, Lcom/zyao89/view/zloading/Z_TYPE;->newInstance()Lcom/zyao89/view/zloading/ZLoadingBuilder;

    move-result-object p1

    iput-object p1, p0, Lcom/zyao89/view/zloading/ZLoadingView;->mZLoadingBuilder:Lcom/zyao89/view/zloading/ZLoadingBuilder;

    .line 55
    new-instance p1, Lcom/zyao89/view/zloading/ZLoadingDrawable;

    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingView;->mZLoadingBuilder:Lcom/zyao89/view/zloading/ZLoadingBuilder;

    invoke-direct {p1, v0}, Lcom/zyao89/view/zloading/ZLoadingDrawable;-><init>(Lcom/zyao89/view/zloading/ZLoadingBuilder;)V

    iput-object p1, p0, Lcom/zyao89/view/zloading/ZLoadingView;->mZLoadingDrawable:Lcom/zyao89/view/zloading/ZLoadingDrawable;

    .line 56
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/ZLoadingView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/zyao89/view/zloading/ZLoadingDrawable;->initParams(Landroid/content/Context;)V

    .line 57
    iget-object p1, p0, Lcom/zyao89/view/zloading/ZLoadingView;->mZLoadingDrawable:Lcom/zyao89/view/zloading/ZLoadingDrawable;

    invoke-virtual {p0, p1}, Lcom/zyao89/view/zloading/ZLoadingView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

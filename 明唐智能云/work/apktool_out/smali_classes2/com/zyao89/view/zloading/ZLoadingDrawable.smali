.class public Lcom/zyao89/view/zloading/ZLoadingDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "ZLoadingDrawable.java"

# interfaces
.implements Landroid/graphics/drawable/Animatable;


# instance fields
.field private final mZLoadingBuilder:Lcom/zyao89/view/zloading/ZLoadingBuilder;


# direct methods
.method constructor <init>(Lcom/zyao89/view/zloading/ZLoadingBuilder;)V
    .locals 1

    .line 22
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 23
    iput-object p1, p0, Lcom/zyao89/view/zloading/ZLoadingDrawable;->mZLoadingBuilder:Lcom/zyao89/view/zloading/ZLoadingBuilder;

    .line 24
    new-instance v0, Lcom/zyao89/view/zloading/ZLoadingDrawable$1;

    invoke-direct {v0, p0}, Lcom/zyao89/view/zloading/ZLoadingDrawable$1;-><init>(Lcom/zyao89/view/zloading/ZLoadingDrawable;)V

    invoke-virtual {p1, v0}, Lcom/zyao89/view/zloading/ZLoadingBuilder;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 1

    .line 57
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/ZLoadingDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 58
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingDrawable;->mZLoadingBuilder:Lcom/zyao89/view/zloading/ZLoadingBuilder;

    invoke-virtual {v0, p1}, Lcom/zyao89/view/zloading/ZLoadingBuilder;->draw(Landroid/graphics/Canvas;)V

    :cond_0
    return-void
.end method

.method public getIntrinsicHeight()I
    .locals 1

    .line 101
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingDrawable;->mZLoadingBuilder:Lcom/zyao89/view/zloading/ZLoadingBuilder;

    invoke-virtual {v0}, Lcom/zyao89/view/zloading/ZLoadingBuilder;->getIntrinsicHeight()F

    move-result v0

    float-to-int v0, v0

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    .line 107
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingDrawable;->mZLoadingBuilder:Lcom/zyao89/view/zloading/ZLoadingBuilder;

    invoke-virtual {v0}, Lcom/zyao89/view/zloading/ZLoadingBuilder;->getIntrinsicWidth()F

    move-result v0

    float-to-int v0, v0

    return v0
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method initParams(Landroid/content/Context;)V
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingDrawable;->mZLoadingBuilder:Lcom/zyao89/view/zloading/ZLoadingBuilder;

    if-eqz v0, :cond_0

    .line 49
    invoke-virtual {v0, p1}, Lcom/zyao89/view/zloading/ZLoadingBuilder;->init(Landroid/content/Context;)V

    .line 50
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingDrawable;->mZLoadingBuilder:Lcom/zyao89/view/zloading/ZLoadingBuilder;

    invoke-virtual {v0, p1}, Lcom/zyao89/view/zloading/ZLoadingBuilder;->initParams(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method public isRunning()Z
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingDrawable;->mZLoadingBuilder:Lcom/zyao89/view/zloading/ZLoadingBuilder;

    invoke-virtual {v0}, Lcom/zyao89/view/zloading/ZLoadingBuilder;->isRunning()Z

    move-result v0

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingDrawable;->mZLoadingBuilder:Lcom/zyao89/view/zloading/ZLoadingBuilder;

    invoke-virtual {v0, p1}, Lcom/zyao89/view/zloading/ZLoadingBuilder;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingDrawable;->mZLoadingBuilder:Lcom/zyao89/view/zloading/ZLoadingBuilder;

    invoke-virtual {v0, p1}, Lcom/zyao89/view/zloading/ZLoadingBuilder;->setColorFilter(Landroid/graphics/ColorFilter;)V

    return-void
.end method

.method public start()V
    .locals 1

    .line 83
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingDrawable;->mZLoadingBuilder:Lcom/zyao89/view/zloading/ZLoadingBuilder;

    invoke-virtual {v0}, Lcom/zyao89/view/zloading/ZLoadingBuilder;->start()V

    return-void
.end method

.method public stop()V
    .locals 1

    .line 89
    iget-object v0, p0, Lcom/zyao89/view/zloading/ZLoadingDrawable;->mZLoadingBuilder:Lcom/zyao89/view/zloading/ZLoadingBuilder;

    invoke-virtual {v0}, Lcom/zyao89/view/zloading/ZLoadingBuilder;->stop()V

    return-void
.end method

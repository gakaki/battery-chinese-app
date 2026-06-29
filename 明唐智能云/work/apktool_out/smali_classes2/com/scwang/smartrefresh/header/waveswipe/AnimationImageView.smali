.class public Lcom/scwang/smartrefresh/header/waveswipe/AnimationImageView;
.super Landroid/widget/ImageView;
.source "AnimationImageView.java"


# instance fields
.field private mListener:Landroid/view/animation/Animation$AnimationListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public onAnimationEnd()V
    .locals 2

    .line 66
    invoke-super {p0}, Landroid/widget/ImageView;->onAnimationEnd()V

    .line 67
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/waveswipe/AnimationImageView;->mListener:Landroid/view/animation/Animation$AnimationListener;

    if-eqz v0, :cond_0

    .line 68
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/waveswipe/AnimationImageView;->getAnimation()Landroid/view/animation/Animation;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/view/animation/Animation$AnimationListener;->onAnimationEnd(Landroid/view/animation/Animation;)V

    :cond_0
    return-void
.end method

.method public onAnimationStart()V
    .locals 2

    .line 55
    invoke-super {p0}, Landroid/widget/ImageView;->onAnimationStart()V

    .line 56
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/waveswipe/AnimationImageView;->mListener:Landroid/view/animation/Animation$AnimationListener;

    if-eqz v0, :cond_0

    .line 57
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/waveswipe/AnimationImageView;->getAnimation()Landroid/view/animation/Animation;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/view/animation/Animation$AnimationListener;->onAnimationStart(Landroid/view/animation/Animation;)V

    :cond_0
    return-void
.end method

.method public setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/scwang/smartrefresh/header/waveswipe/AnimationImageView;->mListener:Landroid/view/animation/Animation$AnimationListener;

    return-void
.end method

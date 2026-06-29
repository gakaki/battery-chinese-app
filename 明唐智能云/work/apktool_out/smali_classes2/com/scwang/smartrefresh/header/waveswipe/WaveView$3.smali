.class Lcom/scwang/smartrefresh/header/waveswipe/WaveView$3;
.super Ljava/lang/Object;
.source "WaveView.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/scwang/smartrefresh/header/waveswipe/WaveView;->startDisappearCircleAnimation()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/scwang/smartrefresh/header/waveswipe/WaveView;


# direct methods
.method constructor <init>(Lcom/scwang/smartrefresh/header/waveswipe/WaveView;)V
    .locals 0

    .line 581
    iput-object p1, p0, Lcom/scwang/smartrefresh/header/waveswipe/WaveView$3;->this$0:Lcom/scwang/smartrefresh/header/waveswipe/WaveView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 590
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/waveswipe/WaveView$3;->this$0:Lcom/scwang/smartrefresh/header/waveswipe/WaveView;

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/waveswipe/WaveView;->access$100(Lcom/scwang/smartrefresh/header/waveswipe/WaveView;)V

    .line 591
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/waveswipe/WaveView$3;->this$0:Lcom/scwang/smartrefresh/header/waveswipe/WaveView;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/scwang/smartrefresh/header/waveswipe/WaveView;->access$202(Lcom/scwang/smartrefresh/header/waveswipe/WaveView;Z)Z

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.class Lcom/scwang/smartrefresh/header/WaveSwipeHeader$3;
.super Ljava/lang/Object;
.source "WaveSwipeHeader.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/scwang/smartrefresh/header/WaveSwipeHeader;->onFinish(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;Z)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/scwang/smartrefresh/header/WaveSwipeHeader;


# direct methods
.method constructor <init>(Lcom/scwang/smartrefresh/header/WaveSwipeHeader;)V
    .locals 0

    .line 257
    iput-object p1, p0, Lcom/scwang/smartrefresh/header/WaveSwipeHeader$3;->this$0:Lcom/scwang/smartrefresh/header/WaveSwipeHeader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 0

    .line 261
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/WaveSwipeHeader$3;->this$0:Lcom/scwang/smartrefresh/header/WaveSwipeHeader;

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/WaveSwipeHeader;->access$100(Lcom/scwang/smartrefresh/header/WaveSwipeHeader;)Lcom/scwang/smartrefresh/header/WaveSwipeHeader$ProgressAnimationImageView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/scwang/smartrefresh/header/WaveSwipeHeader$ProgressAnimationImageView;->stopProgress()V

    .line 262
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/WaveSwipeHeader$3;->this$0:Lcom/scwang/smartrefresh/header/WaveSwipeHeader;

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/WaveSwipeHeader;->access$100(Lcom/scwang/smartrefresh/header/WaveSwipeHeader;)Lcom/scwang/smartrefresh/header/WaveSwipeHeader$ProgressAnimationImageView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/scwang/smartrefresh/header/WaveSwipeHeader$ProgressAnimationImageView;->makeProgressTransparent()V

    .line 263
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/WaveSwipeHeader$3;->this$0:Lcom/scwang/smartrefresh/header/WaveSwipeHeader;

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/WaveSwipeHeader;->access$000(Lcom/scwang/smartrefresh/header/WaveSwipeHeader;)Lcom/scwang/smartrefresh/header/waveswipe/WaveView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/scwang/smartrefresh/header/waveswipe/WaveView;->startDisappearCircleAnimation()V

    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 0

    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 0

    return-void
.end method

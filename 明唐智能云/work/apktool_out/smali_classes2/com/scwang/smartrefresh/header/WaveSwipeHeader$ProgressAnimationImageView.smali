.class Lcom/scwang/smartrefresh/header/WaveSwipeHeader$ProgressAnimationImageView;
.super Lcom/scwang/smartrefresh/header/waveswipe/AnimationImageView;
.source "WaveSwipeHeader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/scwang/smartrefresh/header/WaveSwipeHeader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ProgressAnimationImageView"
.end annotation


# instance fields
.field private final mProgress:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;

.field final synthetic this$0:Lcom/scwang/smartrefresh/header/WaveSwipeHeader;


# direct methods
.method public constructor <init>(Lcom/scwang/smartrefresh/header/WaveSwipeHeader;Landroid/content/Context;)V
    .locals 1

    .line 307
    iput-object p1, p0, Lcom/scwang/smartrefresh/header/WaveSwipeHeader$ProgressAnimationImageView;->this$0:Lcom/scwang/smartrefresh/header/WaveSwipeHeader;

    .line 308
    invoke-direct {p0, p2}, Lcom/scwang/smartrefresh/header/waveswipe/AnimationImageView;-><init>(Landroid/content/Context;)V

    .line 309
    new-instance v0, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;

    invoke-direct {v0, p2, p1}, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;-><init>(Landroid/content/Context;Landroid/view/View;)V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/WaveSwipeHeader$ProgressAnimationImageView;->mProgress:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;

    const/4 p1, 0x0

    .line 310
    invoke-virtual {v0, p1}, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;->setBackgroundColor(I)V

    .line 311
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/WaveSwipeHeader$ProgressAnimationImageView;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/scwang/smartrefresh/header/waveswipe/DisplayUtil;->isOver600dp(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 312
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/WaveSwipeHeader$ProgressAnimationImageView;->mProgress:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;

    invoke-virtual {p2, p1}, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;->updateSizes(I)V

    .line 314
    :cond_0
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/WaveSwipeHeader$ProgressAnimationImageView;->mProgress:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;

    invoke-virtual {p0, p1}, Lcom/scwang/smartrefresh/header/WaveSwipeHeader$ProgressAnimationImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private makeMeasureSpecExactly(I)I
    .locals 1

    const/high16 v0, 0x40000000    # 2.0f

    .line 323
    invoke-static {p1, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    return p1
.end method


# virtual methods
.method public makeProgressTransparent()V
    .locals 2

    .line 327
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/WaveSwipeHeader$ProgressAnimationImageView;->mProgress:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;->setAlpha(I)V

    return-void
.end method

.method public measure()V
    .locals 2

    .line 318
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/WaveSwipeHeader$ProgressAnimationImageView;->mProgress:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;

    invoke-virtual {v0}, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;->getIntrinsicWidth()I

    move-result v0

    .line 319
    invoke-direct {p0, v0}, Lcom/scwang/smartrefresh/header/WaveSwipeHeader$ProgressAnimationImageView;->makeMeasureSpecExactly(I)I

    move-result v1

    invoke-direct {p0, v0}, Lcom/scwang/smartrefresh/header/WaveSwipeHeader$ProgressAnimationImageView;->makeMeasureSpecExactly(I)I

    move-result v0

    invoke-virtual {p0, v1, v0}, Lcom/scwang/smartrefresh/header/WaveSwipeHeader$ProgressAnimationImageView;->measure(II)V

    return-void
.end method

.method public scaleWithKeepingAspectRatio(F)V
    .locals 0

    .line 374
    invoke-virtual {p0, p1}, Lcom/scwang/smartrefresh/header/WaveSwipeHeader$ProgressAnimationImageView;->setScaleX(F)V

    .line 375
    invoke-virtual {p0, p1}, Lcom/scwang/smartrefresh/header/WaveSwipeHeader$ProgressAnimationImageView;->setScaleY(F)V

    return-void
.end method

.method public setArrowScale(F)V
    .locals 1

    .line 335
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/WaveSwipeHeader$ProgressAnimationImageView;->mProgress:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;

    invoke-virtual {v0, p1}, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;->setArrowScale(F)V

    return-void
.end method

.method public setProgressAlpha(I)V
    .locals 1

    .line 339
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/WaveSwipeHeader$ProgressAnimationImageView;->mProgress:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;

    invoke-virtual {v0, p1}, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;->setAlpha(I)V

    return-void
.end method

.method public varargs setProgressColorSchemeColors([I)V
    .locals 1

    .line 359
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/WaveSwipeHeader$ProgressAnimationImageView;->mProgress:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;

    invoke-virtual {v0, p1}, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;->setColorSchemeColors([I)V

    return-void
.end method

.method public varargs setProgressColorSchemeColorsFromResource([I)V
    .locals 4

    .line 363
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/WaveSwipeHeader$ProgressAnimationImageView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 364
    array-length v1, p1

    new-array v1, v1, [I

    const/4 v2, 0x0

    .line 366
    :goto_0
    array-length v3, p1

    if-ge v2, v3, :cond_0

    .line 367
    aget v3, p1, v2

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 370
    :cond_0
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/WaveSwipeHeader$ProgressAnimationImageView;->this$0:Lcom/scwang/smartrefresh/header/WaveSwipeHeader;

    invoke-virtual {p1, v1}, Lcom/scwang/smartrefresh/header/WaveSwipeHeader;->setColorSchemeColors([I)V

    return-void
.end method

.method public setProgressRotation(F)V
    .locals 1

    .line 347
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/WaveSwipeHeader$ProgressAnimationImageView;->mProgress:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;

    invoke-virtual {v0, p1}, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;->setProgressRotation(F)V

    return-void
.end method

.method public setProgressStartEndTrim(FF)V
    .locals 1

    .line 343
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/WaveSwipeHeader$ProgressAnimationImageView;->mProgress:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;

    invoke-virtual {v0, p1, p2}, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;->setStartEndTrim(FF)V

    return-void
.end method

.method public showArrow(Z)V
    .locals 1

    .line 331
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/WaveSwipeHeader$ProgressAnimationImageView;->mProgress:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;

    invoke-virtual {v0, p1}, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;->showArrow(Z)V

    return-void
.end method

.method public startProgress()V
    .locals 1

    .line 351
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/WaveSwipeHeader$ProgressAnimationImageView;->mProgress:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;

    invoke-virtual {v0}, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;->start()V

    return-void
.end method

.method public stopProgress()V
    .locals 1

    .line 355
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/WaveSwipeHeader$ProgressAnimationImageView;->mProgress:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;

    invoke-virtual {v0}, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;->stop()V

    return-void
.end method

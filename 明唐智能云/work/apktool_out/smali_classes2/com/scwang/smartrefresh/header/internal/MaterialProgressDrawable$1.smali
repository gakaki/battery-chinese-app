.class Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$1;
.super Landroid/view/animation/Animation;
.source "MaterialProgressDrawable.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;->setupAnimators()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;

.field final synthetic val$ring:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$Ring;


# direct methods
.method constructor <init>(Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$Ring;)V
    .locals 0

    .line 359
    iput-object p1, p0, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$1;->this$0:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;

    iput-object p2, p0, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$1;->val$ring:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$Ring;

    invoke-direct {p0}, Landroid/view/animation/Animation;-><init>()V

    return-void
.end method


# virtual methods
.method public applyTransformation(FLandroid/view/animation/Transformation;)V
    .locals 8

    .line 362
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$1;->this$0:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;

    iget-boolean p2, p2, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;->mFinishing:Z

    if-eqz p2, :cond_0

    .line 363
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$1;->this$0:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;

    iget-object v0, p0, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$1;->val$ring:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$Ring;

    invoke-virtual {p2, p1, v0}, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;->applyFinishTranslation(FLcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$Ring;)V

    goto :goto_0

    .line 367
    :cond_0
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$1;->this$0:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;

    iget-object v0, p0, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$1;->val$ring:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$Ring;

    invoke-virtual {p2, v0}, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;->getMinProgressArc(Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$Ring;)F

    move-result p2

    .line 368
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$1;->val$ring:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$Ring;

    invoke-virtual {v0}, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$Ring;->getStartingEndTrim()F

    move-result v0

    .line 369
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$1;->val$ring:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$Ring;

    invoke-virtual {v1}, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$Ring;->getStartingStartTrim()F

    move-result v1

    .line 370
    iget-object v2, p0, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$1;->val$ring:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$Ring;

    invoke-virtual {v2}, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$Ring;->getStartingRotation()F

    move-result v2

    .line 372
    iget-object v3, p0, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$1;->this$0:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;

    iget-object v4, p0, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$1;->val$ring:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$Ring;

    invoke-virtual {v3, p1, v4}, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;->updateRingColor(FLcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$Ring;)V

    const v3, 0x3f4ccccd    # 0.8f

    const/high16 v4, 0x3f000000    # 0.5f

    cmpg-float v5, p1, v4

    if-gtz v5, :cond_1

    div-float v5, p1, v4

    sub-float v6, v3, p2

    .line 382
    sget-object v7, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;->MATERIAL_INTERPOLATOR:Landroid/view/animation/Interpolator;

    .line 384
    invoke-interface {v7, v5}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v5

    mul-float v6, v6, v5

    add-float/2addr v1, v6

    .line 385
    iget-object v5, p0, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$1;->val$ring:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$Ring;

    invoke-virtual {v5, v1}, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$Ring;->setStartTrim(F)V

    :cond_1
    cmpl-float v1, p1, v4

    if-lez v1, :cond_2

    sub-float/2addr v3, p2

    sub-float p2, p1, v4

    div-float/2addr p2, v4

    .line 397
    sget-object v1, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;->MATERIAL_INTERPOLATOR:Landroid/view/animation/Interpolator;

    .line 398
    invoke-interface {v1, p2}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result p2

    mul-float v3, v3, p2

    add-float/2addr v0, v3

    .line 399
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$1;->val$ring:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$Ring;

    invoke-virtual {p2, v0}, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$Ring;->setEndTrim(F)V

    :cond_2
    const/high16 p2, 0x3e800000    # 0.25f

    mul-float p2, p2, p1

    add-float/2addr v2, p2

    .line 403
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$1;->val$ring:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$Ring;

    invoke-virtual {p2, v2}, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$Ring;->setRotation(F)V

    const/high16 p2, 0x43580000    # 216.0f

    mul-float p1, p1, p2

    const/high16 p2, 0x44870000    # 1080.0f

    .line 405
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$1;->this$0:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;

    iget v0, v0, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;->mRotationCount:F

    const/high16 v1, 0x40a00000    # 5.0f

    div-float/2addr v0, v1

    mul-float v0, v0, p2

    add-float/2addr p1, v0

    .line 407
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable$1;->this$0:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;

    invoke-virtual {p2, p1}, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;->setRotation(F)V

    :goto_0
    return-void
.end method

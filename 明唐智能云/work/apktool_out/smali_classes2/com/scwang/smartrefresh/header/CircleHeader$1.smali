.class Lcom/scwang/smartrefresh/header/CircleHeader$1;
.super Ljava/lang/Object;
.source "CircleHeader.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/scwang/smartrefresh/header/CircleHeader;->onStartAnimator(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field speed:F

.field springBollY:F

.field springRatio:F

.field springstatus:I

.field final synthetic this$0:Lcom/scwang/smartrefresh/header/CircleHeader;

.field final synthetic val$reboundHeight:F


# direct methods
.method constructor <init>(Lcom/scwang/smartrefresh/header/CircleHeader;F)V
    .locals 0

    .line 293
    iput-object p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->this$0:Lcom/scwang/smartrefresh/header/CircleHeader;

    iput p2, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->val$reboundHeight:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 294
    iput p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->speed:F

    .line 296
    iput p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->springRatio:F

    const/4 p1, 0x0

    .line 297
    iput p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->springstatus:I

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 7

    .line 300
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    .line 301
    iget v1, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->springstatus:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_0

    cmpg-float v1, v0, v2

    if-gtz v1, :cond_0

    .line 302
    iput v3, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->springstatus:I

    .line 303
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->this$0:Lcom/scwang/smartrefresh/header/CircleHeader;

    invoke-static {v1}, Lcom/scwang/smartrefresh/header/CircleHeader;->access$000(Lcom/scwang/smartrefresh/header/CircleHeader;)F

    move-result v1

    sub-float v1, v0, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iput v1, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->speed:F

    .line 305
    :cond_0
    iget v1, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->springstatus:I

    const/4 v4, 0x2

    if-ne v1, v3, :cond_2

    neg-float v1, v0

    .line 306
    iget v5, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->val$reboundHeight:F

    div-float/2addr v1, v5

    iput v1, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->springRatio:F

    .line 307
    iget-object v5, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->this$0:Lcom/scwang/smartrefresh/header/CircleHeader;

    invoke-static {v5}, Lcom/scwang/smartrefresh/header/CircleHeader;->access$100(Lcom/scwang/smartrefresh/header/CircleHeader;)F

    move-result v5

    cmpl-float v1, v1, v5

    if-ltz v1, :cond_1

    .line 308
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->this$0:Lcom/scwang/smartrefresh/header/CircleHeader;

    iget v2, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->springRatio:F

    invoke-static {v1, v2}, Lcom/scwang/smartrefresh/header/CircleHeader;->access$102(Lcom/scwang/smartrefresh/header/CircleHeader;F)F

    .line 309
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->this$0:Lcom/scwang/smartrefresh/header/CircleHeader;

    invoke-static {v1}, Lcom/scwang/smartrefresh/header/CircleHeader;->access$300(Lcom/scwang/smartrefresh/header/CircleHeader;)F

    move-result v2

    add-float/2addr v2, v0

    invoke-static {v1, v2}, Lcom/scwang/smartrefresh/header/CircleHeader;->access$202(Lcom/scwang/smartrefresh/header/CircleHeader;F)F

    .line 310
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->this$0:Lcom/scwang/smartrefresh/header/CircleHeader;

    invoke-static {v1}, Lcom/scwang/smartrefresh/header/CircleHeader;->access$000(Lcom/scwang/smartrefresh/header/CircleHeader;)F

    move-result v1

    sub-float v1, v0, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iput v1, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->speed:F

    goto :goto_0

    .line 312
    :cond_1
    iput v4, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->springstatus:I

    .line 313
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->this$0:Lcom/scwang/smartrefresh/header/CircleHeader;

    invoke-static {v1, v2}, Lcom/scwang/smartrefresh/header/CircleHeader;->access$102(Lcom/scwang/smartrefresh/header/CircleHeader;F)F

    .line 314
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->this$0:Lcom/scwang/smartrefresh/header/CircleHeader;

    invoke-static {v1, v3}, Lcom/scwang/smartrefresh/header/CircleHeader;->access$402(Lcom/scwang/smartrefresh/header/CircleHeader;Z)Z

    .line 315
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->this$0:Lcom/scwang/smartrefresh/header/CircleHeader;

    invoke-static {v1, v3}, Lcom/scwang/smartrefresh/header/CircleHeader;->access$502(Lcom/scwang/smartrefresh/header/CircleHeader;Z)Z

    .line 316
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->this$0:Lcom/scwang/smartrefresh/header/CircleHeader;

    invoke-static {v1}, Lcom/scwang/smartrefresh/header/CircleHeader;->access$200(Lcom/scwang/smartrefresh/header/CircleHeader;)F

    move-result v1

    iput v1, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->springBollY:F

    .line 319
    :cond_2
    :goto_0
    iget v1, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->springstatus:I

    if-ne v1, v4, :cond_3

    .line 320
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->this$0:Lcom/scwang/smartrefresh/header/CircleHeader;

    invoke-static {v1}, Lcom/scwang/smartrefresh/header/CircleHeader;->access$200(Lcom/scwang/smartrefresh/header/CircleHeader;)F

    move-result v1

    iget-object v2, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->this$0:Lcom/scwang/smartrefresh/header/CircleHeader;

    invoke-static {v2}, Lcom/scwang/smartrefresh/header/CircleHeader;->access$300(Lcom/scwang/smartrefresh/header/CircleHeader;)F

    move-result v2

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v2, v4

    cmpl-float v1, v1, v2

    if-lez v1, :cond_3

    .line 321
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->this$0:Lcom/scwang/smartrefresh/header/CircleHeader;

    invoke-static {v1}, Lcom/scwang/smartrefresh/header/CircleHeader;->access$300(Lcom/scwang/smartrefresh/header/CircleHeader;)F

    move-result v2

    div-float/2addr v2, v4

    iget-object v5, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->this$0:Lcom/scwang/smartrefresh/header/CircleHeader;

    invoke-static {v5}, Lcom/scwang/smartrefresh/header/CircleHeader;->access$200(Lcom/scwang/smartrefresh/header/CircleHeader;)F

    move-result v5

    iget v6, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->speed:F

    sub-float/2addr v5, v6

    invoke-static {v2, v5}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-static {v1, v2}, Lcom/scwang/smartrefresh/header/CircleHeader;->access$202(Lcom/scwang/smartrefresh/header/CircleHeader;F)F

    .line 322
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    iget-object v1, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->this$0:Lcom/scwang/smartrefresh/header/CircleHeader;

    invoke-static {v1}, Lcom/scwang/smartrefresh/header/CircleHeader;->access$300(Lcom/scwang/smartrefresh/header/CircleHeader;)F

    move-result v1

    div-float/2addr v1, v4

    iget v2, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->springBollY:F

    sub-float/2addr v1, v2

    mul-float p1, p1, v1

    add-float/2addr p1, v2

    .line 323
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->this$0:Lcom/scwang/smartrefresh/header/CircleHeader;

    invoke-static {v1}, Lcom/scwang/smartrefresh/header/CircleHeader;->access$200(Lcom/scwang/smartrefresh/header/CircleHeader;)F

    move-result v1

    cmpl-float v1, v1, p1

    if-lez v1, :cond_3

    .line 324
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->this$0:Lcom/scwang/smartrefresh/header/CircleHeader;

    invoke-static {v1, p1}, Lcom/scwang/smartrefresh/header/CircleHeader;->access$202(Lcom/scwang/smartrefresh/header/CircleHeader;F)F

    .line 328
    :cond_3
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->this$0:Lcom/scwang/smartrefresh/header/CircleHeader;

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/CircleHeader;->access$500(Lcom/scwang/smartrefresh/header/CircleHeader;)Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->this$0:Lcom/scwang/smartrefresh/header/CircleHeader;

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/CircleHeader;->access$000(Lcom/scwang/smartrefresh/header/CircleHeader;)F

    move-result p1

    cmpg-float p1, v0, p1

    if-gez p1, :cond_4

    .line 329
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->this$0:Lcom/scwang/smartrefresh/header/CircleHeader;

    invoke-static {p1, v3}, Lcom/scwang/smartrefresh/header/CircleHeader;->access$602(Lcom/scwang/smartrefresh/header/CircleHeader;Z)Z

    .line 330
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->this$0:Lcom/scwang/smartrefresh/header/CircleHeader;

    const/4 v1, 0x0

    invoke-static {p1, v1}, Lcom/scwang/smartrefresh/header/CircleHeader;->access$502(Lcom/scwang/smartrefresh/header/CircleHeader;Z)Z

    .line 331
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->this$0:Lcom/scwang/smartrefresh/header/CircleHeader;

    invoke-static {p1, v3}, Lcom/scwang/smartrefresh/header/CircleHeader;->access$702(Lcom/scwang/smartrefresh/header/CircleHeader;Z)Z

    .line 332
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->this$0:Lcom/scwang/smartrefresh/header/CircleHeader;

    const/16 v1, 0x5a

    invoke-static {p1, v1}, Lcom/scwang/smartrefresh/header/CircleHeader;->access$802(Lcom/scwang/smartrefresh/header/CircleHeader;I)I

    .line 333
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->this$0:Lcom/scwang/smartrefresh/header/CircleHeader;

    invoke-static {p1, v1}, Lcom/scwang/smartrefresh/header/CircleHeader;->access$902(Lcom/scwang/smartrefresh/header/CircleHeader;I)I

    .line 335
    :cond_4
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->this$0:Lcom/scwang/smartrefresh/header/CircleHeader;

    invoke-static {p1, v0}, Lcom/scwang/smartrefresh/header/CircleHeader;->access$002(Lcom/scwang/smartrefresh/header/CircleHeader;F)F

    .line 336
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader$1;->this$0:Lcom/scwang/smartrefresh/header/CircleHeader;

    invoke-virtual {p1}, Lcom/scwang/smartrefresh/header/CircleHeader;->invalidate()V

    return-void
.end method

.class Lcom/dcloud/android/v4/widget/MaterialProgressDrawable$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dcloud/android/v4/widget/MaterialProgressDrawable;->setupAnimators()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dcloud/android/v4/widget/MaterialProgressDrawable;

.field final synthetic val$ring:Lcom/dcloud/android/v4/widget/MaterialProgressDrawable$Ring;


# direct methods
.method constructor <init>(Lcom/dcloud/android/v4/widget/MaterialProgressDrawable;Lcom/dcloud/android/v4/widget/MaterialProgressDrawable$Ring;)V
    .locals 0

    iput-object p1, p0, Lcom/dcloud/android/v4/widget/MaterialProgressDrawable$2;->this$0:Lcom/dcloud/android/v4/widget/MaterialProgressDrawable;

    iput-object p2, p0, Lcom/dcloud/android/v4/widget/MaterialProgressDrawable$2;->val$ring:Lcom/dcloud/android/v4/widget/MaterialProgressDrawable$Ring;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 0

    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 4

    iget-object v0, p0, Lcom/dcloud/android/v4/widget/MaterialProgressDrawable$2;->val$ring:Lcom/dcloud/android/v4/widget/MaterialProgressDrawable$Ring;

    .line 1
    invoke-virtual {v0}, Lcom/dcloud/android/v4/widget/MaterialProgressDrawable$Ring;->storeOriginals()V

    iget-object v0, p0, Lcom/dcloud/android/v4/widget/MaterialProgressDrawable$2;->val$ring:Lcom/dcloud/android/v4/widget/MaterialProgressDrawable$Ring;

    .line 2
    invoke-virtual {v0}, Lcom/dcloud/android/v4/widget/MaterialProgressDrawable$Ring;->goToNextColor()V

    iget-object v0, p0, Lcom/dcloud/android/v4/widget/MaterialProgressDrawable$2;->val$ring:Lcom/dcloud/android/v4/widget/MaterialProgressDrawable$Ring;

    .line 3
    invoke-virtual {v0}, Lcom/dcloud/android/v4/widget/MaterialProgressDrawable$Ring;->getEndTrim()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dcloud/android/v4/widget/MaterialProgressDrawable$Ring;->setStartTrim(F)V

    iget-object v0, p0, Lcom/dcloud/android/v4/widget/MaterialProgressDrawable$2;->this$0:Lcom/dcloud/android/v4/widget/MaterialProgressDrawable;

    .line 4
    iget-boolean v1, v0, Lcom/dcloud/android/v4/widget/MaterialProgressDrawable;->mFinishing:Z

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    .line 7
    iput-boolean v1, v0, Lcom/dcloud/android/v4/widget/MaterialProgressDrawable;->mFinishing:Z

    const-wide/16 v2, 0x534

    .line 8
    invoke-virtual {p1, v2, v3}, Landroid/view/animation/Animation;->setDuration(J)V

    iget-object p1, p0, Lcom/dcloud/android/v4/widget/MaterialProgressDrawable$2;->val$ring:Lcom/dcloud/android/v4/widget/MaterialProgressDrawable$Ring;

    .line 9
    invoke-virtual {p1, v1}, Lcom/dcloud/android/v4/widget/MaterialProgressDrawable$Ring;->setShowArrow(Z)V

    goto :goto_0

    .line 11
    :cond_0
    invoke-static {v0}, Lcom/dcloud/android/v4/widget/MaterialProgressDrawable;->access$400(Lcom/dcloud/android/v4/widget/MaterialProgressDrawable;)F

    move-result p1

    const/high16 v1, 0x3f800000    # 1.0f

    add-float/2addr p1, v1

    const/high16 v1, 0x40a00000    # 5.0f

    rem-float/2addr p1, v1

    invoke-static {v0, p1}, Lcom/dcloud/android/v4/widget/MaterialProgressDrawable;->access$402(Lcom/dcloud/android/v4/widget/MaterialProgressDrawable;F)F

    :goto_0
    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 1

    iget-object p1, p0, Lcom/dcloud/android/v4/widget/MaterialProgressDrawable$2;->this$0:Lcom/dcloud/android/v4/widget/MaterialProgressDrawable;

    const/4 v0, 0x0

    .line 1
    invoke-static {p1, v0}, Lcom/dcloud/android/v4/widget/MaterialProgressDrawable;->access$402(Lcom/dcloud/android/v4/widget/MaterialProgressDrawable;F)F

    return-void
.end method

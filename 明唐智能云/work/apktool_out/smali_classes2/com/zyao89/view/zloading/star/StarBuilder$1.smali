.class Lcom/zyao89/view/zloading/star/StarBuilder$1;
.super Ljava/lang/Object;
.source "StarBuilder.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/zyao89/view/zloading/star/StarBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/zyao89/view/zloading/star/StarBuilder;


# direct methods
.method constructor <init>(Lcom/zyao89/view/zloading/star/StarBuilder;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/zyao89/view/zloading/star/StarBuilder$1;->this$0:Lcom/zyao89/view/zloading/star/StarBuilder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 3

    .line 44
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    .line 45
    iget-object v0, p0, Lcom/zyao89/view/zloading/star/StarBuilder$1;->this$0:Lcom/zyao89/view/zloading/star/StarBuilder;

    invoke-static {v0}, Lcom/zyao89/view/zloading/star/StarBuilder;->access$100(Lcom/zyao89/view/zloading/star/StarBuilder;)F

    move-result v1

    const v2, 0x3ecccccd    # 0.4f

    mul-float v1, v1, v2

    mul-float v1, v1, p1

    invoke-static {v0, v1}, Lcom/zyao89/view/zloading/star/StarBuilder;->access$002(Lcom/zyao89/view/zloading/star/StarBuilder;F)F

    .line 46
    iget-object p1, p0, Lcom/zyao89/view/zloading/star/StarBuilder$1;->this$0:Lcom/zyao89/view/zloading/star/StarBuilder;

    invoke-static {p1}, Lcom/zyao89/view/zloading/star/StarBuilder;->access$000(Lcom/zyao89/view/zloading/star/StarBuilder;)F

    move-result v0

    const/high16 v1, 0x41200000    # 10.0f

    add-float/2addr v0, v1

    const v1, 0x3f666666    # 0.9f

    mul-float v0, v0, v1

    invoke-static {p1, v0}, Lcom/zyao89/view/zloading/star/StarBuilder;->access$202(Lcom/zyao89/view/zloading/star/StarBuilder;F)F

    return-void
.end method

.class Lcom/scwang/smartrefresh/header/CircleHeader$2;
.super Ljava/lang/Object;
.source "CircleHeader.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/scwang/smartrefresh/header/CircleHeader;->onFinish(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;Z)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/scwang/smartrefresh/header/CircleHeader;


# direct methods
.method constructor <init>(Lcom/scwang/smartrefresh/header/CircleHeader;)V
    .locals 0

    .line 349
    iput-object p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader$2;->this$0:Lcom/scwang/smartrefresh/header/CircleHeader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 352
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/CircleHeader$2;->this$0:Lcom/scwang/smartrefresh/header/CircleHeader;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {v0, p1}, Lcom/scwang/smartrefresh/header/CircleHeader;->access$1002(Lcom/scwang/smartrefresh/header/CircleHeader;F)F

    .line 353
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader$2;->this$0:Lcom/scwang/smartrefresh/header/CircleHeader;

    invoke-virtual {p1}, Lcom/scwang/smartrefresh/header/CircleHeader;->invalidate()V

    return-void
.end method

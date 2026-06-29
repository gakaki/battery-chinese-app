.class public Lcom/g/gysdk/view/LoadingImageView;
.super Landroid/widget/ImageView;


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field private a:Landroid/view/animation/Animation;

.field private b:Landroid/view/animation/LinearInterpolator;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/g/gysdk/view/LoadingImageView;->a:Landroid/view/animation/Animation;

    iput-object p1, p0, Lcom/g/gysdk/view/LoadingImageView;->b:Landroid/view/animation/LinearInterpolator;

    invoke-virtual {p0}, Lcom/g/gysdk/view/LoadingImageView;->a()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/g/gysdk/view/LoadingImageView;->a:Landroid/view/animation/Animation;

    iput-object p1, p0, Lcom/g/gysdk/view/LoadingImageView;->b:Landroid/view/animation/LinearInterpolator;

    invoke-virtual {p0}, Lcom/g/gysdk/view/LoadingImageView;->a()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/g/gysdk/view/LoadingImageView;->a:Landroid/view/animation/Animation;

    iput-object p1, p0, Lcom/g/gysdk/view/LoadingImageView;->b:Landroid/view/animation/LinearInterpolator;

    invoke-virtual {p0}, Lcom/g/gysdk/view/LoadingImageView;->a()V

    return-void
.end method


# virtual methods
.method protected a()V
    .locals 2

    sget v0, Lcom/g/gysdk/R$anim;->gy_anim_loading:I

    invoke-virtual {p0}, Lcom/g/gysdk/view/LoadingImageView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    iput-object v0, p0, Lcom/g/gysdk/view/LoadingImageView;->a:Landroid/view/animation/Animation;

    new-instance v0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    iput-object v0, p0, Lcom/g/gysdk/view/LoadingImageView;->b:Landroid/view/animation/LinearInterpolator;

    iget-object v1, p0, Lcom/g/gysdk/view/LoadingImageView;->a:Landroid/view/animation/Animation;

    invoke-virtual {v1, v0}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    return-void
.end method

.method public b()V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/g/gysdk/view/LoadingImageView;->setVisibility(I)V

    iget-object v0, p0, Lcom/g/gysdk/view/LoadingImageView;->a:Landroid/view/animation/Animation;

    invoke-virtual {p0, v0}, Lcom/g/gysdk/view/LoadingImageView;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

.method public c()V
    .locals 1

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/g/gysdk/view/LoadingImageView;->setVisibility(I)V

    invoke-virtual {p0}, Lcom/g/gysdk/view/LoadingImageView;->clearAnimation()V

    return-void
.end method

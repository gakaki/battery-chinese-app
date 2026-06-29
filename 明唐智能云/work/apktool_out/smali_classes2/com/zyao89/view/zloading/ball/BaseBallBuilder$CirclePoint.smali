.class Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;
.super Ljava/lang/Object;
.source "BaseBallBuilder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/zyao89/view/zloading/ball/BaseBallBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "CirclePoint"
.end annotation


# instance fields
.field private mEnabled:Z

.field private mOffsetX:F

.field private mOffsetY:F

.field private final mX:F

.field private final mY:F


# direct methods
.method constructor <init>(FF)V
    .locals 1

    .line 124
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 119
    iput v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->mOffsetX:F

    .line 120
    iput v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->mOffsetY:F

    const/4 v0, 0x1

    .line 121
    iput-boolean v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->mEnabled:Z

    .line 125
    iput p1, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->mX:F

    .line 126
    iput p2, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->mY:F

    return-void
.end method


# virtual methods
.method draw(Landroid/graphics/Canvas;FLandroid/graphics/Paint;)V
    .locals 2

    .line 156
    iget-boolean v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->mEnabled:Z

    if-eqz v0, :cond_0

    .line 158
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->getX()F

    move-result v0

    invoke-virtual {p0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->getY()F

    move-result v1

    invoke-virtual {p1, v0, v1, p2, p3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method getX()F
    .locals 2

    .line 131
    iget v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->mX:F

    iget v1, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->mOffsetX:F

    add-float/2addr v0, v1

    return v0
.end method

.method getY()F
    .locals 2

    .line 136
    iget v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->mY:F

    iget v1, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->mOffsetY:F

    add-float/2addr v0, v1

    return v0
.end method

.method public setEnabled(Z)V
    .locals 0

    .line 151
    iput-boolean p1, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->mEnabled:Z

    return-void
.end method

.method setOffsetX(F)V
    .locals 0

    .line 141
    iput p1, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->mOffsetX:F

    return-void
.end method

.method setOffsetY(F)V
    .locals 0

    .line 146
    iput p1, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->mOffsetY:F

    return-void
.end method

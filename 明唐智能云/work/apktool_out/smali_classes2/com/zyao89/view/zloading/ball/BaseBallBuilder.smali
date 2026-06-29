.class abstract Lcom/zyao89/view/zloading/ball/BaseBallBuilder;
.super Lcom/zyao89/view/zloading/ZLoadingBuilder;
.source "BaseBallBuilder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;
    }
.end annotation


# static fields
.field private static final PROP_VALUE:F = 0.55191505f


# instance fields
.field protected final mBallPoints:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;",
            ">;"
        }
    .end annotation
.end field

.field protected mPaint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 19
    invoke-direct {p0}, Lcom/zyao89/view/zloading/ZLoadingBuilder;-><init>()V

    .line 24
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    return-void
.end method


# virtual methods
.method protected final drawBall(Landroid/graphics/Canvas;Landroid/graphics/Path;Landroid/graphics/Paint;)V
    .locals 10

    .line 91
    invoke-virtual {p2}, Landroid/graphics/Path;->reset()V

    .line 92
    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->getX()F

    move-result v0

    iget-object v2, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v2, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v2}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->getY()F

    move-result v2

    invoke-virtual {p2, v0, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 93
    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->getX()F

    move-result v4

    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->getY()F

    move-result v5

    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->getX()F

    move-result v6

    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->getY()F

    move-result v7

    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    const/4 v2, 0x3

    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->getX()F

    move-result v8

    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->getY()F

    move-result v9

    move-object v3, p2

    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 94
    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->getX()F

    move-result v4

    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->getY()F

    move-result v5

    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    const/4 v2, 0x5

    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->getX()F

    move-result v6

    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->getY()F

    move-result v7

    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    const/4 v2, 0x6

    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->getX()F

    move-result v8

    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->getY()F

    move-result v9

    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 95
    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    const/4 v2, 0x7

    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->getX()F

    move-result v4

    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->getY()F

    move-result v5

    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->getX()F

    move-result v6

    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->getY()F

    move-result v7

    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    const/16 v2, 0x9

    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->getX()F

    move-result v8

    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->getY()F

    move-result v9

    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 96
    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    const/16 v2, 0xa

    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->getX()F

    move-result v4

    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->getY()F

    move-result v5

    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    const/16 v2, 0xb

    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->getX()F

    move-result v6

    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v0, v2}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->getY()F

    move-result v7

    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->getX()F

    move-result v8

    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-virtual {v0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;->getY()F

    move-result v9

    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 97
    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method protected initPaint(F)V
    .locals 3

    .line 34
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mPaint:Landroid/graphics/Paint;

    .line 35
    sget-object v2, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 36
    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 37
    iget-object p1, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mPaint:Landroid/graphics/Paint;

    const/high16 v0, -0x1000000

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 38
    iget-object p1, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 39
    iget-object p1, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 40
    iget-object p1, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 41
    iget-object p1, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    return-void
.end method

.method protected final initPoints(F)V
    .locals 9

    .line 61
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->getViewCenterX()F

    move-result v0

    .line 62
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->getViewCenterY()F

    move-result v1

    .line 63
    new-instance v2, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    sub-float v3, v0, p1

    invoke-direct {v2, v3, v1}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;-><init>(FF)V

    .line 64
    iget-object v4, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v4, v2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 65
    new-instance v2, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    const v4, 0x3f0d4a4e

    mul-float v4, v4, p1

    add-float v5, v1, v4

    invoke-direct {v2, v3, v5}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;-><init>(FF)V

    .line 66
    iget-object v6, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v6, v2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 67
    new-instance v2, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    sub-float v6, v0, v4

    add-float v7, v1, p1

    invoke-direct {v2, v6, v7}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;-><init>(FF)V

    .line 68
    iget-object v8, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v8, v2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 69
    new-instance v2, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-direct {v2, v0, v7}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;-><init>(FF)V

    .line 70
    iget-object v8, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v8, v2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 71
    new-instance v2, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    add-float v8, v0, v4

    invoke-direct {v2, v8, v7}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;-><init>(FF)V

    .line 72
    iget-object v7, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v7, v2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 73
    new-instance v2, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    add-float v7, v0, p1

    invoke-direct {v2, v7, v5}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;-><init>(FF)V

    .line 74
    iget-object v5, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v5, v2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 75
    new-instance v2, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-direct {v2, v7, v1}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;-><init>(FF)V

    .line 76
    iget-object v5, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v5, v2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 77
    new-instance v2, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    sub-float v4, v1, v4

    invoke-direct {v2, v7, v4}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;-><init>(FF)V

    .line 78
    iget-object v5, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v5, v2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 79
    new-instance v2, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    sub-float/2addr v1, p1

    invoke-direct {v2, v8, v1}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;-><init>(FF)V

    .line 80
    iget-object p1, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {p1, v2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 81
    new-instance p1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-direct {p1, v0, v1}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;-><init>(FF)V

    .line 82
    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 83
    new-instance p1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-direct {p1, v6, v1}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;-><init>(FF)V

    .line 84
    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 85
    new-instance p1, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;

    invoke-direct {p1, v3, v4}, Lcom/zyao89/view/zloading/ball/BaseBallBuilder$CirclePoint;-><init>(FF)V

    .line 86
    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mBallPoints:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method protected setAlpha(I)V
    .locals 1

    .line 103
    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method protected setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    .line 109
    iget-object v0, p0, Lcom/zyao89/view/zloading/ball/BaseBallBuilder;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method

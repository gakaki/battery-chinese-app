.class Lcom/zyao89/view/zloading/path/MusicPathBuilder$MusicParam;
.super Ljava/lang/Object;
.source "MusicPathBuilder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/zyao89/view/zloading/path/MusicPathBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "MusicParam"
.end annotation


# instance fields
.field private final mCircleRectF:Landroid/graphics/RectF;

.field private final mLineEndPointF:Landroid/graphics/PointF;

.field private final mLineStartPointF:Landroid/graphics/PointF;

.field private mOffsetY:F


# direct methods
.method constructor <init>(Landroid/graphics/RectF;Landroid/graphics/PointF;Landroid/graphics/PointF;)V
    .locals 1

    .line 280
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 277
    iput v0, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder$MusicParam;->mOffsetY:F

    .line 281
    iput-object p1, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder$MusicParam;->mCircleRectF:Landroid/graphics/RectF;

    .line 282
    iput-object p2, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder$MusicParam;->mLineStartPointF:Landroid/graphics/PointF;

    .line 283
    iput-object p3, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder$MusicParam;->mLineEndPointF:Landroid/graphics/PointF;

    return-void
.end method


# virtual methods
.method clear()V
    .locals 1

    const/4 v0, 0x0

    .line 313
    iput v0, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder$MusicParam;->mOffsetY:F

    return-void
.end method

.method getCircleRectF()Landroid/graphics/RectF;
    .locals 1

    .line 288
    iget-object v0, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder$MusicParam;->mCircleRectF:Landroid/graphics/RectF;

    return-object v0
.end method

.method getLineEndPointF()Landroid/graphics/PointF;
    .locals 1

    .line 298
    iget-object v0, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder$MusicParam;->mLineEndPointF:Landroid/graphics/PointF;

    return-object v0
.end method

.method getLineStartPointF()Landroid/graphics/PointF;
    .locals 1

    .line 293
    iget-object v0, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder$MusicParam;->mLineStartPointF:Landroid/graphics/PointF;

    return-object v0
.end method

.method getOffsetY()F
    .locals 1

    .line 303
    iget v0, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder$MusicParam;->mOffsetY:F

    return v0
.end method

.method setOffsetY(F)V
    .locals 0

    .line 308
    iput p1, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder$MusicParam;->mOffsetY:F

    return-void
.end method

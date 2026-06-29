.class public Lcom/taobao/weex/ui/action/GraphicPosition;
.super Ljava/lang/Object;


# instance fields
.field private mBottom:F

.field private mLeft:F

.field private mRight:F

.field private mTop:F


# direct methods
.method public constructor <init>(FFFF)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/taobao/weex/ui/action/GraphicPosition;->mLeft:F

    iput p2, p0, Lcom/taobao/weex/ui/action/GraphicPosition;->mTop:F

    iput p3, p0, Lcom/taobao/weex/ui/action/GraphicPosition;->mRight:F

    iput p4, p0, Lcom/taobao/weex/ui/action/GraphicPosition;->mBottom:F

    return-void
.end method


# virtual methods
.method public getBottom()F
    .locals 1

    iget v0, p0, Lcom/taobao/weex/ui/action/GraphicPosition;->mBottom:F

    return v0
.end method

.method public getLeft()F
    .locals 1

    iget v0, p0, Lcom/taobao/weex/ui/action/GraphicPosition;->mLeft:F

    return v0
.end method

.method public getRight()F
    .locals 1

    iget v0, p0, Lcom/taobao/weex/ui/action/GraphicPosition;->mRight:F

    return v0
.end method

.method public getTop()F
    .locals 1

    iget v0, p0, Lcom/taobao/weex/ui/action/GraphicPosition;->mTop:F

    return v0
.end method

.method public setBottom(F)V
    .locals 0

    iput p1, p0, Lcom/taobao/weex/ui/action/GraphicPosition;->mBottom:F

    return-void
.end method

.method public setLeft(F)V
    .locals 0

    iput p1, p0, Lcom/taobao/weex/ui/action/GraphicPosition;->mLeft:F

    return-void
.end method

.method public setRight(F)V
    .locals 0

    iput p1, p0, Lcom/taobao/weex/ui/action/GraphicPosition;->mRight:F

    return-void
.end method

.method public setTop(F)V
    .locals 0

    iput p1, p0, Lcom/taobao/weex/ui/action/GraphicPosition;->mTop:F

    return-void
.end method

.method public update(FFFF)V
    .locals 0

    iput p1, p0, Lcom/taobao/weex/ui/action/GraphicPosition;->mTop:F

    iput p2, p0, Lcom/taobao/weex/ui/action/GraphicPosition;->mBottom:F

    iput p3, p0, Lcom/taobao/weex/ui/action/GraphicPosition;->mLeft:F

    iput p4, p0, Lcom/taobao/weex/ui/action/GraphicPosition;->mRight:F

    return-void
.end method

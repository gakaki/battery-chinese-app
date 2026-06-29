.class public Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;
.super Lcom/scwang/smartrefresh/layout/internal/pathview/PathsView;
.source "FlyView.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 17
    invoke-direct {p0, p1}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsView;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 18
    invoke-direct {p0, p1, v0, v1}, Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;->initView(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 22
    invoke-direct {p0, p1, p2}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    .line 23
    invoke-direct {p0, p1, p2, v0}, Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;->initView(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 27
    invoke-direct {p0, p1, p2, p3}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 28
    invoke-direct {p0, p1, p2, p3}, Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;->initView(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private initView(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    const/4 p1, 0x1

    new-array p1, p1, [I

    const/4 p2, 0x0

    const/4 p3, -0x1

    aput p3, p1, p2

    .line 32
    invoke-virtual {p0, p1}, Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;->parserColors([I)V

    const-string p1, "M2.01,21L23,12 2.01,3 2,10l15,2 -15,2z"

    .line 33
    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;->parserPaths([Ljava/lang/String;)V

    const/high16 p1, 0x41c80000    # 25.0f

    .line 34
    invoke-static {p1}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;->dp2px(F)I

    move-result p2

    invoke-virtual {p0, p2}, Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;->setMinimumWidth(I)V

    .line 35
    invoke-static {p1}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;->dp2px(F)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;->setMinimumHeight(I)V

    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 1

    .line 40
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;->getSuggestedMinimumWidth()I

    move-result v0

    invoke-static {v0, p1}, Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;->resolveSize(II)I

    move-result p1

    .line 41
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;->getSuggestedMinimumHeight()I

    move-result v0

    invoke-static {v0, p2}, Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;->resolveSize(II)I

    move-result p2

    .line 40
    invoke-virtual {p0, p1, p2}, Lcom/scwang/smartrefresh/header/flyrefresh/FlyView;->setMeasuredDimension(II)V

    return-void
.end method

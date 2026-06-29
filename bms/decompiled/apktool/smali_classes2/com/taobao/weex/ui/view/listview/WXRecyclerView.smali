.class public Lcom/taobao/weex/ui/view/listview/WXRecyclerView;
.super Landroidx/recyclerview/widget/RecyclerView;

# interfaces
.implements Lcom/taobao/weex/ui/view/gesture/WXGestureObservable;


# static fields
.field public static final TYPE_GRID_LAYOUT:I = 0x2

.field public static final TYPE_LINEAR_LAYOUT:I = 0x1

.field public static final TYPE_STAGGERED_GRID_LAYOUT:I = 0x3


# instance fields
.field private NestInfo:Lcom/alibaba/fastjson/JSONObject;

.field private hasTouch:Z

.field private headerHeight:F

.field public isNestParent:Z

.field isStartFling:Z

.field private lastY:Ljava/lang/Float;

.field mChildScrollListener:Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;

.field private mCurrentDy:I

.field private mFlingHelper:Lio/dcloud/weex/FlingHelper;

.field private mGesture:Lcom/taobao/weex/ui/view/gesture/WXGesture;

.field private mInstanceId:Ljava/lang/String;

.field mParentScrollListener:Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;

.field private scrollable:Z

.field private totalDy:I

.field private velocityY:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->scrollable:Z

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->hasTouch:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->NestInfo:Lcom/alibaba/fastjson/JSONObject;

    iput-boolean p1, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->isNestParent:Z

    iput p1, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->mCurrentDy:I

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iput-object v1, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->lastY:Ljava/lang/Float;

    iput p1, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->totalDy:I

    iput p1, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->velocityY:I

    iput v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->headerHeight:F

    iput-boolean p1, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->isStartFling:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    invoke-direct {p0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->scrollable:Z

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->hasTouch:Z

    const/4 p2, 0x0

    iput-object p2, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->NestInfo:Lcom/alibaba/fastjson/JSONObject;

    iput-boolean p1, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->isNestParent:Z

    iput p1, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->mCurrentDy:I

    const/4 p2, 0x0

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->lastY:Ljava/lang/Float;

    iput p1, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->totalDy:I

    iput p1, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->velocityY:I

    iput p2, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->headerHeight:F

    iput-boolean p1, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->isStartFling:Z

    return-void
.end method

.method static synthetic access$002(Lcom/taobao/weex/ui/view/listview/WXRecyclerView;I)I
    .locals 0

    iput p1, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->mCurrentDy:I

    return p1
.end method

.method static synthetic access$100(Lcom/taobao/weex/ui/view/listview/WXRecyclerView;)V
    .locals 0

    invoke-direct {p0}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->dispatchChildFling()V

    return-void
.end method

.method static synthetic access$202(Lcom/taobao/weex/ui/view/listview/WXRecyclerView;I)I
    .locals 0

    iput p1, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->totalDy:I

    return p1
.end method

.method static synthetic access$212(Lcom/taobao/weex/ui/view/listview/WXRecyclerView;I)I
    .locals 1

    iget v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->totalDy:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->totalDy:I

    return v0
.end method

.method static synthetic access$300(Lcom/taobao/weex/ui/view/listview/WXRecyclerView;)V
    .locals 0

    invoke-direct {p0}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->dispatchParentFling()V

    return-void
.end method

.method static synthetic access$400(Lcom/taobao/weex/ui/view/listview/WXRecyclerView;IZ)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->canParentScrollVertically(IZ)Z

    move-result p0

    return p0
.end method

.method static synthetic access$501(Lcom/taobao/weex/ui/view/listview/WXRecyclerView;I)V
    .locals 0

    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    return-void
.end method

.method private canParentScrollVertically(IZ)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p1, v0, :cond_2

    if-ne p1, v0, :cond_2

    :try_start_0
    iget-object p1, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->NestInfo:Lcom/alibaba/fastjson/JSONObject;

    if-eqz p1, :cond_2

    iget-boolean p1, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->isNestParent:Z

    if-eqz p1, :cond_2

    invoke-direct {p0}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->getChildRecylerView()Lcom/taobao/weex/ui/view/listview/WXRecyclerView;

    move-result-object p1

    if-nez p1, :cond_0

    return v0

    :cond_0
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p1, v1}, Landroidx/recyclerview/widget/RecyclerView;->getLocalVisibleRect(Landroid/graphics/Rect;)Z

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getHeight()I

    move-result v2

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v2, v1

    if-nez v2, :cond_1

    invoke-virtual {p1}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->isScrollTop()Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez p1, :cond_1

    const/4 p1, 0x0

    return p1

    :cond_1
    return v0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2
    return p2
.end method

.method private childFling(I)V
    .locals 2

    invoke-direct {p0}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->getChildRecylerView()Lcom/taobao/weex/ui/view/listview/WXRecyclerView;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Landroidx/recyclerview/widget/RecyclerView;->fling(II)Z

    :cond_0
    return-void
.end method

.method private dispatchChildFling()V
    .locals 5

    invoke-direct {p0}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->isScrollEnd()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->velocityY:I

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->mFlingHelper:Lio/dcloud/weex/FlingHelper;

    invoke-virtual {v1, v0}, Lio/dcloud/weex/FlingHelper;->getSplineFlingDistance(I)D

    move-result-wide v0

    iget v2, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->totalDy:I

    int-to-double v2, v2

    cmpl-double v4, v0, v2

    if-lez v4, :cond_0

    iget-object v4, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->mFlingHelper:Lio/dcloud/weex/FlingHelper;

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v0, v2

    invoke-virtual {v4, v0, v1}, Lio/dcloud/weex/FlingHelper;->getVelocityByDistance(D)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->childFling(I)V

    :cond_0
    const/4 v0, 0x0

    iput v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->totalDy:I

    iput v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->velocityY:I

    return-void
.end method

.method private dispatchParentFling()V
    .locals 8

    invoke-direct {p0}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->getParentRecyclerView()Lcom/taobao/weex/ui/view/listview/WXRecyclerView;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->isScrollTop()Z

    move-result v1

    if-eqz v1, :cond_1

    iget v1, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->velocityY:I

    if-eqz v1, :cond_1

    iget-object v2, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->mFlingHelper:Lio/dcloud/weex/FlingHelper;

    invoke-virtual {v2, v1}, Lio/dcloud/weex/FlingHelper;->getSplineFlingDistance(I)D

    move-result-wide v1

    iget v3, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->totalDy:I

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    int-to-double v3, v3

    const/4 v5, 0x0

    cmpl-double v6, v1, v3

    if-lez v6, :cond_0

    iget-object v3, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->mFlingHelper:Lio/dcloud/weex/FlingHelper;

    iget v4, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->totalDy:I

    int-to-double v6, v4

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v1, v6

    invoke-virtual {v3, v1, v2}, Lio/dcloud/weex/FlingHelper;->getVelocityByDistance(D)I

    move-result v1

    neg-int v1, v1

    invoke-virtual {v0, v5, v1}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->fling(II)Z

    :cond_0
    iput v5, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->totalDy:I

    iput v5, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->velocityY:I

    :cond_1
    return-void
.end method

.method private getChildRecylerView()Lcom/taobao/weex/ui/view/listview/WXRecyclerView;
    .locals 3

    iget-object v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->NestInfo:Lcom/alibaba/fastjson/JSONObject;

    if-eqz v0, :cond_2

    iget-boolean v1, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->isNestParent:Z

    if-eqz v1, :cond_2

    const-string v1, "isSwipelist"

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->NestInfo:Lcom/alibaba/fastjson/JSONObject;

    const-string v1, "swipeId"

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/taobao/weex/WXSDKManager;->getInstance()Lcom/taobao/weex/WXSDKManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/taobao/weex/WXSDKManager;->getWXRenderManager()Lcom/taobao/weex/ui/WXRenderManager;

    move-result-object v1

    iget-object v2, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->mInstanceId:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Lcom/taobao/weex/ui/WXRenderManager;->getWXComponentById(Ljava/lang/String;Ljava/lang/String;)Lcom/taobao/weex/ui/component/WXComponent;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0, v0}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->getDCWXSliderComponent(Lcom/taobao/weex/ui/component/WXComponent;)Lio/dcloud/feature/weex/extend/DCWXSlider;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lio/dcloud/feature/weex/extend/DCWXSlider;->getCurrentIndex()I

    move-result v1

    invoke-virtual {v0, v1}, Lio/dcloud/feature/uniapp/ui/component/AbsVContainer;->getChild(I)Lcom/taobao/weex/ui/component/WXComponent;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->NestInfo:Lcom/alibaba/fastjson/JSONObject;

    const-string v1, "nestChildRef"

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/taobao/weex/WXSDKManager;->getInstance()Lcom/taobao/weex/WXSDKManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/taobao/weex/WXSDKManager;->getWXRenderManager()Lcom/taobao/weex/ui/WXRenderManager;

    move-result-object v1

    iget-object v2, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->mInstanceId:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Lcom/taobao/weex/ui/WXRenderManager;->getWXComponent(Ljava/lang/String;Ljava/lang/String;)Lcom/taobao/weex/ui/component/WXComponent;

    move-result-object v0

    :cond_1
    :goto_0
    if-eqz v0, :cond_2

    invoke-virtual {p0, v0}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->getListComponent(Lcom/taobao/weex/ui/component/WXComponent;)Lcom/taobao/weex/ui/component/list/WXListComponent;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/taobao/weex/ui/component/WXComponent;->getHostView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Lcom/taobao/weex/ui/component/WXComponent;->getHostView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/taobao/weex/ui/view/refresh/wrapper/BounceRecyclerView;

    invoke-virtual {v0}, Lcom/taobao/weex/ui/view/refresh/wrapper/BaseBounceView;->getInnerView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;

    return-object v0

    :cond_2
    const/4 v0, 0x0

    return-object v0
.end method

.method private getParentRecyclerView()Lcom/taobao/weex/ui/view/listview/WXRecyclerView;
    .locals 3

    iget-object v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->NestInfo:Lcom/alibaba/fastjson/JSONObject;

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->isNestParent:Z

    if-nez v1, :cond_0

    const-string v1, "listParentId"

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/taobao/weex/WXSDKManager;->getInstance()Lcom/taobao/weex/WXSDKManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/taobao/weex/WXSDKManager;->getWXRenderManager()Lcom/taobao/weex/ui/WXRenderManager;

    move-result-object v1

    iget-object v2, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->mInstanceId:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Lcom/taobao/weex/ui/WXRenderManager;->getWXComponentById(Ljava/lang/String;Ljava/lang/String;)Lcom/taobao/weex/ui/component/WXComponent;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->getListComponent(Lcom/taobao/weex/ui/component/WXComponent;)Lcom/taobao/weex/ui/component/list/WXListComponent;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/taobao/weex/ui/component/WXComponent;->getHostView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/taobao/weex/ui/component/WXComponent;->getHostView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/taobao/weex/ui/view/refresh/wrapper/BounceRecyclerView;

    invoke-virtual {v0}, Lcom/taobao/weex/ui/view/refresh/wrapper/BaseBounceView;->getInnerView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private isScrollEnd()Z
    .locals 2

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->canScrollVertically(I)Z

    move-result v1

    xor-int/2addr v0, v1

    return v0
.end method


# virtual methods
.method public callBackNestParent(Ljava/lang/String;Ljava/lang/String;F)V
    .locals 4

    invoke-direct {p0}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->getParentRecyclerView()Lcom/taobao/weex/ui/view/listview/WXRecyclerView;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v1}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v3, "isNestParent"

    invoke-virtual {v1, v3, v2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "instanceId"

    invoke-virtual {v1, v2, p2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "nestChildRef"

    invoke-virtual {v1, p2, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    const-string p2, "headerHeight"

    invoke-virtual {v1, p2, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->setNestInfo(Lcom/alibaba/fastjson/JSONObject;)V

    :cond_0
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->hasTouch:Z

    iget-object v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->NestInfo:Lcom/alibaba/fastjson/JSONObject;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->isNestParent:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    iput v1, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->velocityY:I

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->stopScroll()V

    :cond_0
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->lastY:Ljava/lang/Float;

    goto :goto_0

    :cond_1
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_2

    iput v1, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->velocityY:I

    :cond_2
    :goto_0
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    iget-object v1, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->mGesture:Lcom/taobao/weex/ui/view/gesture/WXGesture;

    if-eqz v1, :cond_3

    invoke-virtual {v1, p0, p1}, Lcom/taobao/weex/ui/view/gesture/WXGesture;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    or-int/2addr v0, p1

    :cond_3
    return v0
.end method

.method public fling(II)Z
    .locals 2

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->isAttachedToWindow()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-super {p0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->fling(II)Z

    move-result p1

    iget-object v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->NestInfo:Lcom/alibaba/fastjson/JSONObject;

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->isNestParent:Z

    if-eqz v0, :cond_1

    if-eqz p1, :cond_3

    if-gtz p2, :cond_2

    goto :goto_0

    :cond_1
    if-eqz p1, :cond_3

    if-ltz p2, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->isStartFling:Z

    iput p2, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->velocityY:I

    goto :goto_1

    :cond_3
    :goto_0
    iput v1, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->velocityY:I

    :cond_4
    :goto_1
    return p1
.end method

.method public getCurrentDy()I
    .locals 1

    iget v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->mCurrentDy:I

    return v0
.end method

.method public getDCWXSliderComponent(Lcom/taobao/weex/ui/component/WXComponent;)Lio/dcloud/feature/weex/extend/DCWXSlider;
    .locals 2

    instance-of v0, p1, Lio/dcloud/feature/weex/extend/DCWXSlider;

    if-eqz v0, :cond_0

    check-cast p1, Lio/dcloud/feature/weex/extend/DCWXSlider;

    return-object p1

    :cond_0
    instance-of v0, p1, Lcom/taobao/weex/ui/component/WXVContainer;

    if-eqz v0, :cond_2

    check-cast p1, Lcom/taobao/weex/ui/component/WXVContainer;

    invoke-virtual {p1}, Lio/dcloud/feature/uniapp/ui/component/AbsVContainer;->getChildCount()I

    move-result v0

    if-lez v0, :cond_2

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Lio/dcloud/feature/uniapp/ui/component/AbsVContainer;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    invoke-virtual {p1, v0}, Lio/dcloud/feature/uniapp/ui/component/AbsVContainer;->getChild(I)Lcom/taobao/weex/ui/component/WXComponent;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->getDCWXSliderComponent(Lcom/taobao/weex/ui/component/WXComponent;)Lio/dcloud/feature/weex/extend/DCWXSlider;

    move-result-object v1

    if-eqz v1, :cond_1

    return-object v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method public getGestureListener()Lcom/taobao/weex/ui/view/gesture/WXGesture;
    .locals 1

    iget-object v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->mGesture:Lcom/taobao/weex/ui/view/gesture/WXGesture;

    return-object v0
.end method

.method public getListComponent(Lcom/taobao/weex/ui/component/WXComponent;)Lcom/taobao/weex/ui/component/list/WXListComponent;
    .locals 2

    instance-of v0, p1, Lcom/taobao/weex/ui/component/list/WXListComponent;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/taobao/weex/ui/component/list/WXListComponent;

    return-object p1

    :cond_0
    instance-of v0, p1, Lcom/taobao/weex/ui/component/WXVContainer;

    if-eqz v0, :cond_2

    check-cast p1, Lcom/taobao/weex/ui/component/WXVContainer;

    invoke-virtual {p1}, Lio/dcloud/feature/uniapp/ui/component/AbsVContainer;->getChildCount()I

    move-result v0

    if-lez v0, :cond_2

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Lio/dcloud/feature/uniapp/ui/component/AbsVContainer;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    invoke-virtual {p1, v0}, Lio/dcloud/feature/uniapp/ui/component/AbsVContainer;->getChild(I)Lcom/taobao/weex/ui/component/WXComponent;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->getListComponent(Lcom/taobao/weex/ui/component/WXComponent;)Lcom/taobao/weex/ui/component/list/WXListComponent;

    move-result-object v1

    if-eqz v1, :cond_1

    return-object v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method public initView(Landroid/content/Context;II)V
    .locals 6

    const/4 v3, 0x1

    const/high16 v4, 0x42000000    # 32.0f

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v5, p3

    invoke-virtual/range {v0 .. v5}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->initView(Landroid/content/Context;IIFI)V

    return-void
.end method

.method public initView(Landroid/content/Context;IIFI)V
    .locals 7

    const/4 p4, 0x2

    if-ne p2, p4, :cond_0

    new-instance p2, Lcom/taobao/weex/ui/view/listview/WXRecyclerView$3;

    const/4 v5, 0x0

    move-object v0, p2

    move-object v1, p0

    move-object v2, p1

    move v3, p3

    move v4, p5

    move v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView$3;-><init>(Lcom/taobao/weex/ui/view/listview/WXRecyclerView;Landroid/content/Context;IIZI)V

    :goto_0
    invoke-virtual {p0, p2}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    goto :goto_1

    :cond_0
    const/4 p4, 0x3

    if-ne p2, p4, :cond_1

    new-instance p1, Lcom/taobao/weex/ui/view/listview/WXRecyclerView$4;

    invoke-direct {p1, p0, p3, p5, p5}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView$4;-><init>(Lcom/taobao/weex/ui/view/listview/WXRecyclerView;III)V

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    goto :goto_1

    :cond_1
    const/4 p3, 0x1

    if-ne p2, p3, :cond_2

    new-instance p2, Lcom/taobao/weex/ui/view/listview/WXRecyclerView$5;

    const/4 v4, 0x0

    move-object v0, p2

    move-object v1, p0

    move-object v2, p1

    move v3, p5

    move v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView$5;-><init>(Lcom/taobao/weex/ui/view/listview/WXRecyclerView;Landroid/content/Context;IZI)V

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method public isNestScroll()Z
    .locals 1

    iget-object v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->NestInfo:Lcom/alibaba/fastjson/JSONObject;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isScrollTop()Z
    .locals 1

    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->canScrollVertically(I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public isScrollable()Z
    .locals 1

    iget-boolean v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->scrollable:Z

    return v0
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public onNestedFling(Landroid/view/View;FFZ)Z
    .locals 1

    iget-boolean v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->isNestParent:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->NestInfo:Lcom/alibaba/fastjson/JSONObject;

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    invoke-super {p0, p1, p2, p3, p4}, Landroidx/recyclerview/widget/RecyclerView;->onNestedFling(Landroid/view/View;FFZ)Z

    move-result p1

    return p1
.end method

.method public onNestedPreFling(Landroid/view/View;FF)Z
    .locals 3

    iget-boolean v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->isNestParent:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->NestInfo:Lcom/alibaba/fastjson/JSONObject;

    if-eqz v0, :cond_3

    invoke-direct {p0}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->getChildRecylerView()Lcom/taobao/weex/ui/view/listview/WXRecyclerView;

    move-result-object p1

    const/4 p2, 0x0

    const/4 v0, 0x1

    const/4 v1, 0x0

    cmpl-float p2, p3, p2

    if-lez p2, :cond_0

    invoke-direct {p0}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->isScrollEnd()Z

    move-result v2

    if-nez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-gez p2, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->isScrollTop()Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    if-nez v2, :cond_2

    if-nez p1, :cond_2

    return v1

    :cond_2
    float-to-int p1, p3

    invoke-virtual {p0, v1, p1}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->fling(II)Z

    return v0

    :cond_3
    invoke-super {p0, p1, p2, p3}, Landroidx/recyclerview/widget/RecyclerView;->onNestedPreFling(Landroid/view/View;FF)Z

    move-result p1

    return p1
.end method

.method public onNestedPreScroll(Landroid/view/View;II[I)V
    .locals 2

    iget-boolean p1, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->isNestParent:Z

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->NestInfo:Lcom/alibaba/fastjson/JSONObject;

    if-eqz p1, :cond_3

    invoke-direct {p0}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->getChildRecylerView()Lcom/taobao/weex/ui/view/listview/WXRecyclerView;

    move-result-object p1

    const/4 p2, 0x1

    const/4 v0, 0x0

    if-lez p3, :cond_0

    invoke-direct {p0}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->isScrollEnd()Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-gez p3, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->isScrollTop()Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    if-nez v1, :cond_2

    if-eqz p1, :cond_3

    :cond_2
    invoke-virtual {p0, v0, p3}, Landroidx/recyclerview/widget/RecyclerView;->scrollBy(II)V

    aput p3, p4, p2

    :cond_3
    return-void
.end method

.method protected onScrollChanged(IIII)V
    .locals 0

    invoke-super {p0, p1, p2, p3, p4}, Landroidx/recyclerview/widget/RecyclerView;->onScrollChanged(IIII)V

    invoke-static {p1, p2}, Lio/dcloud/common/ui/blur/AppEventForBlurManager;->onScrollChanged(II)V

    return-void
.end method

.method public onStartNestedScroll(Landroid/view/View;Landroid/view/View;I)Z
    .locals 1

    iget-boolean v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->isNestParent:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->NestInfo:Lcom/alibaba/fastjson/JSONObject;

    if-eqz v0, :cond_0

    if-eqz p2, :cond_0

    instance-of v0, p2, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;

    iget-boolean v0, v0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->isNestParent:Z

    if-nez v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    invoke-super {p0, p1, p2, p3}, Landroidx/recyclerview/widget/RecyclerView;->onStartNestedScroll(Landroid/view/View;Landroid/view/View;I)Z

    move-result p1

    return p1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    iget-boolean v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->scrollable:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->NestInfo:Lcom/alibaba/fastjson/JSONObject;

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->isNestParent:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->lastY:Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    cmpl-float v0, v0, v2

    if-nez v0, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->lastY:Ljava/lang/Float;

    :cond_1
    invoke-direct {p0}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->isScrollEnd()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->getChildRecylerView()Lcom/taobao/weex/ui/view/listview/WXRecyclerView;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v3, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->lastY:Ljava/lang/Float;

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    sub-float/2addr v3, v4

    float-to-int v3, v3

    if-eqz v3, :cond_2

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v3}, Landroidx/recyclerview/widget/RecyclerView;->scrollBy(II)V

    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->lastY:Ljava/lang/Float;

    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-ne v0, v1, :cond_4

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/view/View;->hasOnClickListeners()Z

    move-result v1

    if-eqz v1, :cond_4

    instance-of v1, v0, Lcom/taobao/weex/ui/view/refresh/wrapper/BounceRecyclerView;

    if-eqz v1, :cond_4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {p0, v1, v3, v2}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->pointInView(FFF)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getScrollState()I

    move-result v1

    if-nez v1, :cond_4

    invoke-virtual {v0}, Landroid/view/View;->performClick()Z

    :cond_4
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public pointInView(FFF)Z
    .locals 2

    neg-float v0, p3

    cmpl-float v1, p1, v0

    if-ltz v1, :cond_0

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_0

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getRight()I

    move-result v0

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getLeft()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    add-float/2addr v0, p3

    cmpg-float p1, p1, v0

    if-gez p1, :cond_0

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getBottom()I

    move-result p1

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getTop()I

    move-result v0

    sub-int/2addr p1, v0

    int-to-float p1, p1

    add-float/2addr p1, p3

    cmpg-float p1, p2, p1

    if-gez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public registerGestureListener(Lcom/taobao/weex/ui/view/gesture/WXGesture;)V
    .locals 0

    iput-object p1, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->mGesture:Lcom/taobao/weex/ui/view/gesture/WXGesture;

    return-void
.end method

.method public scrollTo(III)V
    .locals 1

    new-instance v0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView$7;

    invoke-direct {v0, p0, p3, p2, p1}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView$7;-><init>(Lcom/taobao/weex/ui/view/listview/WXRecyclerView;III)V

    invoke-static {v0}, Lcom/taobao/weex/common/WXThread;->secure(Ljava/lang/Runnable;)Ljava/lang/Runnable;

    move-result-object p1

    const-wide/16 p2, 0x64

    invoke-virtual {p0, p1, p2, p3}, Landroidx/recyclerview/widget/RecyclerView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public scrollTo(ZIII)V
    .locals 3

    :try_start_0
    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->stopScroll()V

    if-nez p1, :cond_1

    instance-of p1, v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    if-eqz p1, :cond_0

    check-cast v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    neg-int p1, p3

    invoke-virtual {v0, p2, p1}, Landroidx/recyclerview/widget/LinearLayoutManager;->scrollToPositionWithOffset(II)V

    goto :goto_0

    :cond_0
    instance-of p1, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;

    if-eqz p1, :cond_4

    check-cast v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;

    neg-int p1, p3

    invoke-virtual {v0, p2, p1}, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->scrollToPositionWithOffset(II)V

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    if-ne p4, p1, :cond_3

    instance-of p1, v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    const/4 v1, 0x0

    if-eqz p1, :cond_2

    move-object p1, v0

    check-cast p1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstVisibleItemPosition()I

    move-result p1

    check-cast v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->findLastVisibleItemPosition()I

    move-result v0

    if-lt p2, p1, :cond_3

    if-gt p2, v0, :cond_3

    sub-int/2addr p2, p1

    invoke-virtual {p0, p2}, Landroidx/recyclerview/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p1

    add-int/2addr p1, p3

    invoke-virtual {p0, v1, p1}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollBy(II)V

    return-void

    :cond_2
    instance-of p1, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;

    if-eqz p1, :cond_3

    move-object p1, v0

    check-cast p1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->findFirstVisibleItemPositions([I)[I

    move-result-object p1

    check-cast v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->findLastCompletelyVisibleItemPositions([I)[I

    move-result-object v0

    aget p1, p1, v1

    if-lt p2, p1, :cond_3

    aget v0, v0, v1

    if-gt p2, v0, :cond_3

    sub-int/2addr p2, p1

    invoke-virtual {p0, p2}, Landroidx/recyclerview/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p1

    add-int/2addr p1, p3

    invoke-virtual {p0, v1, p1}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollBy(II)V

    return-void

    :cond_3
    invoke-virtual {p0, p2}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollToPosition(I)V

    if-eqz p3, :cond_4

    new-instance p1, Lcom/taobao/weex/ui/view/listview/WXRecyclerView$6;

    invoke-direct {p1, p0, p4, p3}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView$6;-><init>(Lcom/taobao/weex/ui/view/listview/WXRecyclerView;II)V

    invoke-virtual {p0, p1}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->setOnSmoothScrollEndListener(Lcom/taobao/weex/ui/view/listview/ExtendedLinearLayoutManager$OnSmoothScrollEndListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_4
    :goto_0
    return-void
.end method

.method public scrollToPosition(I)V
    .locals 3

    iget-boolean v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->isNestParent:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->NestInfo:Lcom/alibaba/fastjson/JSONObject;

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->getChildRecylerView()Lcom/taobao/weex/ui/view/listview/WXRecyclerView;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    :cond_0
    new-instance v0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView$9;

    invoke-direct {v0, p0, p1}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView$9;-><init>(Lcom/taobao/weex/ui/view/listview/WXRecyclerView;I)V

    const-wide/16 v1, 0x32

    invoke-virtual {p0, v0, v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    :cond_1
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    :goto_0
    return-void
.end method

.method public setNestInfo(Lcom/alibaba/fastjson/JSONObject;)V
    .locals 2

    iput-object p1, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->NestInfo:Lcom/alibaba/fastjson/JSONObject;

    if-eqz p1, :cond_2

    const-string v0, "isNestParent"

    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->isNestParent:Z

    const-string v0, "instanceId"

    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->mInstanceId:Ljava/lang/String;

    iget-object v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->mFlingHelper:Lio/dcloud/weex/FlingHelper;

    if-nez v0, :cond_0

    new-instance v0, Lio/dcloud/weex/FlingHelper;

    invoke-virtual {p0}, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lio/dcloud/weex/FlingHelper;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->mFlingHelper:Lio/dcloud/weex/FlingHelper;

    :cond_0
    iget-boolean v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->isNestParent:Z

    if-eqz v0, :cond_1

    const/high16 v0, 0x20000

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->setDescendantFocusability(I)V

    iget-object v0, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->mParentScrollListener:Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;

    if-nez v0, :cond_2

    const-string v0, "headerHeight"

    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getFloat(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->headerHeight:F

    new-instance p1, Lcom/taobao/weex/ui/view/listview/WXRecyclerView$1;

    invoke-direct {p1, p0}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView$1;-><init>(Lcom/taobao/weex/ui/view/listview/WXRecyclerView;)V

    iput-object p1, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->mParentScrollListener:Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->mChildScrollListener:Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;

    if-nez p1, :cond_2

    new-instance p1, Lcom/taobao/weex/ui/view/listview/WXRecyclerView$2;

    invoke-direct {p1, p0}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView$2;-><init>(Lcom/taobao/weex/ui/view/listview/WXRecyclerView;)V

    iput-object p1, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->mChildScrollListener:Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;

    :goto_0
    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V

    :cond_2
    return-void
.end method

.method public setOnSmoothScrollEndListener(Lcom/taobao/weex/ui/view/listview/ExtendedLinearLayoutManager$OnSmoothScrollEndListener;)V
    .locals 1

    new-instance v0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView$8;

    invoke-direct {v0, p0, p1}, Lcom/taobao/weex/ui/view/listview/WXRecyclerView$8;-><init>(Lcom/taobao/weex/ui/view/listview/WXRecyclerView;Lcom/taobao/weex/ui/view/listview/ExtendedLinearLayoutManager$OnSmoothScrollEndListener;)V

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V

    return-void
.end method

.method public setScrollable(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/taobao/weex/ui/view/listview/WXRecyclerView;->scrollable:Z

    return-void
.end method

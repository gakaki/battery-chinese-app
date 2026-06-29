.class public Lio/dcloud/feature/weex_amap/adapter/control/ControlMgr;
.super Lio/dcloud/feature/weex_amap/adapter/MapAbsMgr;
.source "ControlMgr.java"


# instance fields
.field private mConcurrentCaches:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lio/dcloud/feature/weex_amap/adapter/control/ControlView;",
            ">;"
        }
    .end annotation
.end field

.field private mControlRootView:Landroid/widget/FrameLayout;

.field private mRef:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/taobao/weex/WXSDKInstance;Ljava/lang/String;Lio/dcloud/feature/weex_amap/adapter/WXMapView;Landroid/widget/FrameLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "instance",
            "ref",
            "map",
            "container"
        }
    .end annotation

    .line 22
    invoke-direct {p0, p1, p3}, Lio/dcloud/feature/weex_amap/adapter/MapAbsMgr;-><init>(Lcom/taobao/weex/WXSDKInstance;Lio/dcloud/feature/weex_amap/adapter/WXMapView;)V

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlMgr;->mRef:Ljava/lang/String;

    .line 24
    new-instance p2, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {p2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlMgr;->mConcurrentCaches:Ljava/util/concurrent/ConcurrentHashMap;

    .line 25
    new-instance p2, Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Lcom/taobao/weex/WXSDKInstance;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {p2, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlMgr;->mControlRootView:Landroid/widget/FrameLayout;

    .line 26
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p3, -0x1

    invoke-direct {p1, p3, p3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/4 p3, 0x1

    invoke-virtual {p4, p2, p3, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private removeDiscardControl(Ljava/util/concurrent/ConcurrentHashMap;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "caches"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lio/dcloud/feature/weex_amap/adapter/control/ControlView;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 54
    :goto_0
    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentHashMap;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 55
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;

    invoke-virtual {v1}, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->destroy()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlMgr;->mConcurrentCaches:Ljava/util/concurrent/ConcurrentHashMap;

    .line 57
    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    return-void
.end method


# virtual methods
.method public setControls(Lcom/alibaba/fastjson/JSONArray;)V
    .locals 10
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "array"
        }
    .end annotation

    if-eqz p1, :cond_3

    .line 30
    invoke-virtual {p1}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v0

    if-lez v0, :cond_3

    .line 31
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/4 v1, 0x0

    .line 32
    :goto_0
    invoke-virtual {p1}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 33
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONArray;->getJSONObject(I)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v7

    .line 34
    invoke-virtual {v7}, Lcom/alibaba/fastjson/JSONObject;->hashCode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "id"

    .line 35
    invoke-virtual {v7, v3}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 36
    invoke-virtual {v7, v3}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_0
    iget-object v3, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlMgr;->mConcurrentCaches:Ljava/util/concurrent/ConcurrentHashMap;

    .line 39
    invoke-virtual {v3, v2}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v3, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlMgr;->mConcurrentCaches:Ljava/util/concurrent/ConcurrentHashMap;

    .line 40
    invoke-virtual {v3, v2}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;

    .line 41
    invoke-virtual {v3, v7}, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->update(Lcom/alibaba/fastjson/JSONObject;)V

    .line 42
    invoke-virtual {v0, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 44
    :cond_1
    new-instance v9, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;

    iget-object v4, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlMgr;->mInstance:Lcom/taobao/weex/WXSDKInstance;

    iget-object v5, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlMgr;->mRef:Ljava/lang/String;

    iget-object v8, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlMgr;->mControlRootView:Landroid/widget/FrameLayout;

    move-object v3, v9

    move-object v6, v2

    invoke-direct/range {v3 .. v8}, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;-><init>(Lcom/taobao/weex/WXSDKInstance;Ljava/lang/String;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;Landroid/widget/FrameLayout;)V

    .line 45
    invoke-virtual {v0, v2, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlMgr;->mConcurrentCaches:Ljava/util/concurrent/ConcurrentHashMap;

    .line 48
    invoke-direct {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/control/ControlMgr;->removeDiscardControl(Ljava/util/concurrent/ConcurrentHashMap;)V

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlMgr;->mConcurrentCaches:Ljava/util/concurrent/ConcurrentHashMap;

    .line 49
    invoke-virtual {p1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->putAll(Ljava/util/Map;)V

    :cond_3
    return-void
.end method

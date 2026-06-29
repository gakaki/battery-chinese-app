.class public Lio/dcloud/feature/weex_amap/adapter/control/ControlView;
.super Ljava/lang/Object;
.source "ControlView.java"


# instance fields
.field public clickable:Z

.field public iconPath:Ljava/lang/String;

.field public id:Ljava/lang/String;

.field private mInstance:Lcom/taobao/weex/WXSDKInstance;

.field private mView:Landroid/widget/ImageView;

.field public position:Lcom/alibaba/fastjson/JSONObject;

.field private ref:Ljava/lang/String;

.field private rootView:Landroid/widget/FrameLayout;


# direct methods
.method public constructor <init>(Lcom/taobao/weex/WXSDKInstance;Ljava/lang/String;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;Landroid/widget/FrameLayout;)V
    .locals 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            "instance",
            "ref",
            "id",
            "data",
            "rootView"
        }
    .end annotation

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->clickable:Z

    const-string v1, "iconPath"

    .line 35
    invoke-virtual {p4, v1}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "position"

    invoke-virtual {p4, v2}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->mInstance:Lcom/taobao/weex/WXSDKInstance;

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->ref:Ljava/lang/String;

    iput-object p5, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->rootView:Landroid/widget/FrameLayout;

    .line 39
    invoke-virtual {p4, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->iconPath:Ljava/lang/String;

    .line 40
    invoke-virtual {p4, v2}, Lcom/alibaba/fastjson/JSONObject;->getJSONObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object p2

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->position:Lcom/alibaba/fastjson/JSONObject;

    iput-object p3, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->id:Ljava/lang/String;

    const-string p2, "clickable"

    .line 42
    invoke-virtual {p4, p2}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 43
    invoke-virtual {p4, p2}, Lcom/alibaba/fastjson/JSONObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    invoke-static {p2, p3}, Lio/dcloud/feature/uniapp/utils/UniUtils;->getBoolean(Ljava/lang/Object;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    iput-boolean p2, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->clickable:Z

    .line 45
    :cond_0
    invoke-virtual {p1}, Lcom/taobao/weex/WXSDKInstance;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {p0, p1, p5}, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->createView(Landroid/content/Context;Landroid/widget/FrameLayout;)V

    :cond_1
    return-void
.end method

.method static synthetic access$000(Lio/dcloud/feature/weex_amap/adapter/control/ControlView;)Ljava/lang/String;
    .locals 0

    .line 24
    iget-object p0, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->ref:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lio/dcloud/feature/weex_amap/adapter/control/ControlView;)Lcom/taobao/weex/WXSDKInstance;
    .locals 0

    .line 24
    iget-object p0, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->mInstance:Lcom/taobao/weex/WXSDKInstance;

    return-object p0
.end method

.method static synthetic access$200(Lio/dcloud/feature/weex_amap/adapter/control/ControlView;)Landroid/widget/ImageView;
    .locals 0

    .line 24
    iget-object p0, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->mView:Landroid/widget/ImageView;

    return-object p0
.end method

.method private createView(Landroid/content/Context;Landroid/widget/FrameLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "context",
            "rootView"
        }
    .end annotation

    .line 50
    new-instance p2, Landroid/widget/ImageView;

    invoke-direct {p2, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->mView:Landroid/widget/ImageView;

    .line 51
    invoke-direct {p0}, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->loadIcon()V

    return-void
.end method

.method private loadIcon()V
    .locals 10

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->position:Lcom/alibaba/fastjson/JSONObject;

    const/4 v1, -0x2

    const/4 v2, 0x0

    if-eqz v0, :cond_4

    const-string v3, "width"

    .line 72
    invoke-virtual {v0, v3}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->position:Lcom/alibaba/fastjson/JSONObject;

    .line 73
    invoke-virtual {v0, v3}, Lcom/alibaba/fastjson/JSONObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lio/dcloud/feature/uniapp/utils/UniUtils;->parseInt(Ljava/lang/Object;)I

    move-result v0

    int-to-float v0, v0

    iget-object v3, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->mInstance:Lcom/taobao/weex/WXSDKInstance;

    .line 74
    invoke-virtual {v3}, Lcom/taobao/weex/WXSDKInstance;->getInstanceViewPortWidthWithFloat()F

    move-result v3

    invoke-static {v0, v3}, Lcom/taobao/weex/utils/WXViewUtils;->getRealPxByWidth2(FF)I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, -0x2

    :goto_0
    iget-object v3, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->position:Lcom/alibaba/fastjson/JSONObject;

    const-string v4, "height"

    .line 76
    invoke-virtual {v3, v4}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->position:Lcom/alibaba/fastjson/JSONObject;

    .line 77
    invoke-virtual {v1, v4}, Lcom/alibaba/fastjson/JSONObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lio/dcloud/feature/uniapp/utils/UniUtils;->parseInt(Ljava/lang/Object;)I

    move-result v1

    int-to-float v1, v1

    iget-object v3, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->mInstance:Lcom/taobao/weex/WXSDKInstance;

    .line 78
    invoke-virtual {v3}, Lcom/taobao/weex/WXSDKInstance;->getInstanceViewPortWidthWithFloat()F

    move-result v3

    invoke-static {v1, v3}, Lcom/taobao/weex/utils/WXViewUtils;->getRealPxByWidth2(FF)I

    move-result v1

    :cond_1
    iget-object v3, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->position:Lcom/alibaba/fastjson/JSONObject;

    const-string v4, "top"

    .line 80
    invoke-virtual {v3, v4}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->position:Lcom/alibaba/fastjson/JSONObject;

    .line 81
    invoke-virtual {v3, v4}, Lcom/alibaba/fastjson/JSONObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lio/dcloud/feature/uniapp/utils/UniUtils;->parseInt(Ljava/lang/Object;)I

    move-result v3

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    :goto_1
    iget-object v4, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->position:Lcom/alibaba/fastjson/JSONObject;

    const-string v5, "left"

    .line 83
    invoke-virtual {v4, v5}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    iget-object v2, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->position:Lcom/alibaba/fastjson/JSONObject;

    .line 84
    invoke-virtual {v2, v5}, Lcom/alibaba/fastjson/JSONObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lio/dcloud/feature/uniapp/utils/UniUtils;->parseInt(Ljava/lang/Object;)I

    move-result v2

    :cond_3
    move v7, v0

    move v8, v1

    goto :goto_2

    :cond_4
    const/4 v3, 0x0

    const/4 v7, -0x2

    const/4 v8, -0x2

    :goto_2
    iget-boolean v0, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->clickable:Z

    if-eqz v0, :cond_5

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->mView:Landroid/widget/ImageView;

    .line 88
    new-instance v1, Lio/dcloud/feature/weex_amap/adapter/control/ControlView$1;

    invoke-direct {v1, p0}, Lio/dcloud/feature/weex_amap/adapter/control/ControlView$1;-><init>(Lio/dcloud/feature/weex_amap/adapter/control/ControlView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_3

    :cond_5
    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->mView:Landroid/widget/ImageView;

    const/4 v1, 0x0

    .line 99
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 101
    :goto_3
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v7, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    int-to-float v1, v2

    iget-object v2, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->mInstance:Lcom/taobao/weex/WXSDKInstance;

    .line 102
    invoke-virtual {v2}, Lcom/taobao/weex/WXSDKInstance;->getInstanceViewPortWidthWithFloat()F

    move-result v2

    invoke-static {v1, v2}, Lcom/taobao/weex/utils/WXViewUtils;->getRealPxByWidth2(FF)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    int-to-float v1, v3

    iget-object v2, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->mInstance:Lcom/taobao/weex/WXSDKInstance;

    .line 103
    invoke-virtual {v2}, Lcom/taobao/weex/WXSDKInstance;->getInstanceViewPortWidthWithFloat()F

    move-result v2

    invoke-static {v1, v2}, Lcom/taobao/weex/utils/WXViewUtils;->getRealPxByWidth2(FF)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->rootView:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->mView:Landroid/widget/ImageView;

    .line 104
    invoke-virtual {v1, v2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->mInstance:Lcom/taobao/weex/WXSDKInstance;

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->iconPath:Ljava/lang/String;

    .line 105
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "image"

    invoke-virtual {v0, v1, v2}, Lcom/taobao/weex/WXSDKInstance;->rewriteUri(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 106
    invoke-static {}, Lio/dcloud/feature/weex/adapter/FrescoLoadUtil;->getInstance()Lio/dcloud/feature/uniapp/adapter/UniImageLoadAdapter;

    move-result-object v4

    iget-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->mInstance:Lcom/taobao/weex/WXSDKInstance;

    invoke-virtual {v1}, Lcom/taobao/weex/WXSDKInstance;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v9, Lio/dcloud/feature/weex_amap/adapter/control/ControlView$2;

    invoke-direct {v9, p0}, Lio/dcloud/feature/weex_amap/adapter/control/ControlView$2;-><init>(Lio/dcloud/feature/weex_amap/adapter/control/ControlView;)V

    invoke-interface/range {v4 .. v9}, Lio/dcloud/feature/uniapp/adapter/UniImageLoadAdapter;->loadImageBitmap(Landroid/content/Context;Ljava/lang/String;IILio/dcloud/feature/uniapp/utils/bitmap/BitmapLoadCallback;)V

    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->mView:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 121
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_0
    return-void
.end method

.method public update(Lcom/alibaba/fastjson/JSONObject;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "data"
        }
    .end annotation

    const-string v0, "iconPath"

    .line 55
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 56
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->iconPath:Ljava/lang/String;

    :cond_0
    const-string v0, "position"

    .line 58
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 59
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getJSONObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    iput-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->position:Lcom/alibaba/fastjson/JSONObject;

    :cond_1
    const-string v0, "clickable"

    .line 61
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 62
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {p1, v0}, Lio/dcloud/feature/uniapp/utils/UniUtils;->getBoolean(Ljava/lang/Object;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iput-boolean p1, p0, Lio/dcloud/feature/weex_amap/adapter/control/ControlView;->clickable:Z

    :cond_2
    return-void
.end method

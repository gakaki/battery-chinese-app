.class public Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;
.super Ljava/lang/Object;
.source "AbsMarkerTextView.java"


# instance fields
.field private bgColor:Ljava/lang/String;

.field private borderColor:Ljava/lang/String;

.field private borderRadius:I

.field private borderWidth:I

.field private color:Ljava/lang/String;

.field private content:Ljava/lang/String;

.field private display:Ljava/lang/String;

.field private fontSize:F

.field private mViewPort:F

.field private padding:I

.field private textAlign:I


# direct methods
.method public constructor <init>(Lcom/alibaba/fastjson/JSONObject;F)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "c",
            "viewPort"
        }
    .end annotation

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "#000"

    iput-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->color:Ljava/lang/String;

    const/high16 v0, 0x41300000    # 11.0f

    iput v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->fontSize:F

    const/4 v0, 0x0

    iput v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->borderRadius:I

    iput v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->borderWidth:I

    const-string v1, "#fff"

    iput-object v1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->bgColor:Ljava/lang/String;

    iput v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->padding:I

    const/4 v0, 0x3

    iput v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->textAlign:I

    iput p2, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->mViewPort:F

    .line 32
    invoke-virtual {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->setContent(Lcom/alibaba/fastjson/JSONObject;)V

    .line 33
    invoke-virtual {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->setColor(Lcom/alibaba/fastjson/JSONObject;)V

    .line 34
    invoke-virtual {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->setFontSize(Lcom/alibaba/fastjson/JSONObject;)V

    .line 35
    invoke-virtual {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->setBorderRadius(Lcom/alibaba/fastjson/JSONObject;)V

    .line 36
    invoke-virtual {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->setBorderWidth(Lcom/alibaba/fastjson/JSONObject;)V

    .line 37
    invoke-virtual {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->setBorderColor(Lcom/alibaba/fastjson/JSONObject;)V

    .line 38
    invoke-virtual {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->setBgColor(Lcom/alibaba/fastjson/JSONObject;)V

    .line 39
    invoke-virtual {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->setPadding(Lcom/alibaba/fastjson/JSONObject;)V

    .line 40
    invoke-virtual {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->setDisplay(Lcom/alibaba/fastjson/JSONObject;)V

    .line 41
    invoke-virtual {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->setTextAlign(Lcom/alibaba/fastjson/JSONObject;)V

    return-void
.end method


# virtual methods
.method public destroy()V
    .locals 0

    return-void
.end method

.method public getTextView(Landroid/content/Context;Z)Landroid/widget/TextView;
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "context",
            "isSharp"
        }
    .end annotation

    .line 137
    new-instance v0, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;

    invoke-direct {v0, p1, p2}, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;-><init>(Landroid/content/Context;Z)V

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->bgColor:Ljava/lang/String;

    .line 138
    invoke-static {p1}, Lio/dcloud/feature/weex_amap/adapter/MapResourceUtils;->getColor(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->setBgColor(I)V

    iget p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->padding:I

    .line 139
    invoke-virtual {v0, p1}, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->setTextPadding(I)V

    iget p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->textAlign:I

    .line 140
    invoke-virtual {v0, p1}, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->setGravity(I)V

    iget p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->borderRadius:I

    .line 141
    invoke-virtual {v0, p1}, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->setRadius(I)V

    iget p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->borderWidth:I

    .line 142
    invoke-virtual {v0, p1}, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->setStrokeWidth(I)V

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->borderColor:Ljava/lang/String;

    .line 143
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->borderColor:Ljava/lang/String;

    .line 144
    invoke-static {p1}, Lio/dcloud/feature/weex_amap/adapter/MapResourceUtils;->getColor(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v0, p1}, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->setStrokeColor(I)V

    :cond_0
    iget-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->content:Ljava/lang/String;

    .line 146
    invoke-virtual {v0, p1}, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x0

    .line 147
    invoke-virtual {v0, p1}, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->setIncludeFontPadding(Z)V

    iget-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->color:Ljava/lang/String;

    .line 148
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_1

    iget-object p2, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->color:Ljava/lang/String;

    .line 149
    invoke-static {p2}, Lio/dcloud/feature/weex_amap/adapter/MapResourceUtils;->getColor(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {v0, p2}, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->setTextColor(I)V

    :cond_1
    iget p2, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->fontSize:F

    const/4 v1, 0x0

    cmpl-float v1, p2, v1

    if-lez v1, :cond_2

    iget v1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->mViewPort:F

    .line 152
    invoke-static {p2, v1}, Lio/dcloud/feature/uniapp/utils/UniViewUtils;->getRealPxByWidth(FF)F

    move-result p2

    .line 153
    invoke-virtual {v0, p1, p2}, Lio/dcloud/feature/weex_amap/ui/ArrowTextView;->setTextSize(IF)V

    :cond_2
    return-object v0
.end method

.method public isAlwaysDisPlay()Z
    .locals 2

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->display:Ljava/lang/String;

    .line 101
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->display:Ljava/lang/String;

    const-string v1, "ALWAYS"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public setBgColor(Lcom/alibaba/fastjson/JSONObject;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "c"
        }
    .end annotation

    const-string v0, "bgColor"

    .line 81
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 82
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->bgColor:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public setBorderColor(Lcom/alibaba/fastjson/JSONObject;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "c"
        }
    .end annotation

    const-string v0, "borderColor"

    .line 75
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 76
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->borderColor:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public setBorderRadius(Lcom/alibaba/fastjson/JSONObject;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "c"
        }
    .end annotation

    const-string v0, "borderRadius"

    .line 62
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 63
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lio/dcloud/feature/uniapp/utils/UniUtils;->getInt(Ljava/lang/Object;)I

    move-result p1

    int-to-float p1, p1

    iget v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->mViewPort:F

    invoke-static {p1, v0}, Lcom/taobao/weex/utils/WXViewUtils;->getRealSubPxByWidth(FF)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->borderRadius:I

    :cond_0
    return-void
.end method

.method public setBorderWidth(Lcom/alibaba/fastjson/JSONObject;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "c"
        }
    .end annotation

    const-string v0, "borderWidth"

    .line 68
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 69
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lio/dcloud/feature/uniapp/utils/UniUtils;->getInt(Ljava/lang/Object;)I

    move-result p1

    iput p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->borderWidth:I

    int-to-float p1, p1

    iget v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->mViewPort:F

    .line 70
    invoke-static {p1, v0}, Lio/dcloud/feature/uniapp/utils/UniViewUtils;->getRealSubPxByWidth(FF)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->padding:I

    :cond_0
    return-void
.end method

.method public setColor(Lcom/alibaba/fastjson/JSONObject;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "c"
        }
    .end annotation

    const-string v0, "color"

    .line 50
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 51
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->color:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public setContent(Lcom/alibaba/fastjson/JSONObject;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "c"
        }
    .end annotation

    const-string v0, "content"

    .line 45
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 46
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->content:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public setDisplay(Lcom/alibaba/fastjson/JSONObject;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "c"
        }
    .end annotation

    const-string v0, "display"

    .line 94
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 95
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->display:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public setFontSize(Lcom/alibaba/fastjson/JSONObject;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "c"
        }
    .end annotation

    const-string v0, "fontSize"

    .line 56
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 57
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const/high16 v0, 0x41200000    # 10.0f

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {p1, v0}, Lio/dcloud/feature/uniapp/utils/UniUtils;->getFloat(Ljava/lang/Object;Ljava/lang/Float;)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->fontSize:F

    :cond_0
    return-void
.end method

.method public setPadding(Lcom/alibaba/fastjson/JSONObject;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "c"
        }
    .end annotation

    const-string v0, "padding"

    .line 87
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 88
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->padding:I

    int-to-float p1, p1

    iget v0, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->mViewPort:F

    .line 89
    invoke-static {p1, v0}, Lio/dcloud/feature/uniapp/utils/UniViewUtils;->getRealSubPxByWidth(FF)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->padding:I

    :cond_0
    return-void
.end method

.method public setTextAlign(Lcom/alibaba/fastjson/JSONObject;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "c"
        }
    .end annotation

    const-string v0, "textAlign"

    .line 108
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, 0x3

    iput v1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->textAlign:I

    .line 110
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 111
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    const-string v0, "center"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "right"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x5

    iput p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->textAlign:I

    goto :goto_0

    :cond_1
    const/16 p1, 0x11

    iput p1, p0, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->textAlign:I

    :cond_2
    :goto_0
    return-void
.end method

.method public update(Lcom/alibaba/fastjson/JSONObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "c"
        }
    .end annotation

    .line 124
    invoke-virtual {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->setContent(Lcom/alibaba/fastjson/JSONObject;)V

    .line 125
    invoke-virtual {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->setColor(Lcom/alibaba/fastjson/JSONObject;)V

    .line 126
    invoke-virtual {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->setFontSize(Lcom/alibaba/fastjson/JSONObject;)V

    .line 127
    invoke-virtual {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->setBorderRadius(Lcom/alibaba/fastjson/JSONObject;)V

    .line 128
    invoke-virtual {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->setBorderWidth(Lcom/alibaba/fastjson/JSONObject;)V

    .line 129
    invoke-virtual {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->setBorderColor(Lcom/alibaba/fastjson/JSONObject;)V

    .line 130
    invoke-virtual {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->setBgColor(Lcom/alibaba/fastjson/JSONObject;)V

    .line 131
    invoke-virtual {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->setPadding(Lcom/alibaba/fastjson/JSONObject;)V

    .line 132
    invoke-virtual {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->setDisplay(Lcom/alibaba/fastjson/JSONObject;)V

    .line 133
    invoke-virtual {p0, p1}, Lio/dcloud/feature/weex_amap/adapter/marker/AbsMarkerTextView;->setTextAlign(Lcom/alibaba/fastjson/JSONObject;)V

    return-void
.end method

.class public final LOooO0oO/OooO00o;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LOooO0OO/OooO00o;


# instance fields
.field public final synthetic OooO00o:Lcom/xtao/barcodescan/ui/ScanPreviewActivity;


# direct methods
.method public constructor <init>(Lcom/xtao/barcodescan/ui/ScanPreviewActivity;)V
    .locals 0

    .line 1
    iput-object p1, p0, LOooO0oO/OooO00o;->OooO00o:Lcom/xtao/barcodescan/ui/ScanPreviewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final OooO00o(Landroid/graphics/Bitmap;Ljava/util/List;)V
    .locals 4

    iget-object v0, p0, LOooO0oO/OooO00o;->OooO00o:Lcom/xtao/barcodescan/ui/ScanPreviewActivity;

    .line 1
    iget-object v0, v0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0oo:Lcom/xtao/barcodescan/view/ScanResultPointView;

    const/4 v1, 0x0

    .line 2
    iput-boolean v1, v0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooOOOO:Z

    .line 3
    iput v1, v0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooOOOo:I

    .line 4
    invoke-virtual {v0, p1, p2}, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO00o(Landroid/graphics/Bitmap;Ljava/util/List;)V

    iget-object p1, p0, LOooO0oO/OooO00o;->OooO00o:Lcom/xtao/barcodescan/ui/ScanPreviewActivity;

    .line 5
    iget-object p1, p1, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0oo:Lcom/xtao/barcodescan/view/ScanResultPointView;

    .line 6
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/mlkit/vision/barcode/common/Barcode;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/mlkit/vision/barcode/common/Barcode;

    new-instance p2, Lcom/alibaba/fastjson/JSONArray;

    invoke-direct {p2}, Lcom/alibaba/fastjson/JSONArray;-><init>()V

    new-instance v0, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v0}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    :try_start_0
    const-string v2, "codeType"

    invoke-virtual {p1}, Lcom/google/mlkit/vision/barcode/common/Barcode;->getFormat()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "codeValue"

    invoke-virtual {p1}, Lcom/google/mlkit/vision/barcode/common/Barcode;->getDisplayValue()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "valueType"

    invoke-virtual {p1}, Lcom/google/mlkit/vision/barcode/common/Barcode;->getValueType()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, v2, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p2, v0}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lcom/alibaba/fastjson/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const-class v0, LOooO0oO/OooO00o;

    .line 7
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "xt-log"

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "e:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getLocalizedMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 8
    :goto_0
    iget-object p1, p0, LOooO0oO/OooO00o;->OooO00o:Lcom/xtao/barcodescan/ui/ScanPreviewActivity;

    invoke-virtual {p2}, Lcom/alibaba/fastjson/JSONArray;->toJSONString()Ljava/lang/String;

    move-result-object p2

    .line 9
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v2, "INTENT_KEY_RESULT_SUCCESS"

    invoke-virtual {v0, v2, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p1, v1, v0}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V

    invoke-virtual {p1}, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO00o()V

    :cond_0
    return-void
.end method

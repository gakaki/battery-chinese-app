.class public final LOooO/OooO0oO;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic OooO00o:Lcom/google/mlkit/vision/barcode/common/Barcode;

.field public final synthetic OooO0O0:Lcom/xtao/barcodescan/view/ScanResultPointView;


# direct methods
.method public constructor <init>(Lcom/xtao/barcodescan/view/ScanResultPointView;Lcom/google/mlkit/vision/barcode/common/Barcode;)V
    .locals 0

    .line 1
    iput-object p1, p0, LOooO/OooO0oO;->OooO0O0:Lcom/xtao/barcodescan/view/ScanResultPointView;

    iput-object p2, p0, LOooO/OooO0oO;->OooO00o:Lcom/google/mlkit/vision/barcode/common/Barcode;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 5

    iget-object p1, p0, LOooO/OooO0oO;->OooO0O0:Lcom/xtao/barcodescan/view/ScanResultPointView;

    .line 1
    iget-object p1, p1, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooO0OO:LOooO/OooO0oo;

    if-eqz p1, :cond_0

    .line 2
    iget-object v0, p0, LOooO/OooO0oO;->OooO00o:Lcom/google/mlkit/vision/barcode/common/Barcode;

    check-cast p1, LOooO0oO/OooO0OO;

    .line 3
    new-instance v1, Lcom/alibaba/fastjson/JSONArray;

    invoke-direct {v1}, Lcom/alibaba/fastjson/JSONArray;-><init>()V

    new-instance v2, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v2}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    :try_start_0
    const-string v3, "codeType"

    invoke-virtual {v0}, Lcom/google/mlkit/vision/barcode/common/Barcode;->getFormat()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "codeValue"

    invoke-virtual {v0}, Lcom/google/mlkit/vision/barcode/common/Barcode;->getDisplayValue()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "valueType"

    invoke-virtual {v0}, Lcom/google/mlkit/vision/barcode/common/Barcode;->getValueType()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v1, v2}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lcom/alibaba/fastjson/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    iget-object p1, p1, LOooO0oO/OooO0OO;->OooO00o:Lcom/xtao/barcodescan/ui/ScanPreviewActivity;

    invoke-virtual {v1}, Lcom/alibaba/fastjson/JSONArray;->toJSONString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooOO0O:Ljava/lang/ref/WeakReference;

    .line 4
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    const-string v2, "INTENT_KEY_RESULT_SUCCESS"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V

    invoke-virtual {p1}, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO00o()V

    :cond_0
    return-void
.end method

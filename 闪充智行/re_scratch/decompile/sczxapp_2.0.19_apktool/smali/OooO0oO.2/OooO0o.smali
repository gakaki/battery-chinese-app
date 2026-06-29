.class public final LOooO0oO/OooO0o;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic OooO00o:Ljava/util/List;

.field public final synthetic OooO0O0:LOooO0oO/OooO0oO;


# direct methods
.method public constructor <init>(LOooO0oO/OooO0oO;Ljava/util/List;)V
    .locals 0

    .line 1
    iput-object p1, p0, LOooO0oO/OooO0o;->OooO0O0:LOooO0oO/OooO0oO;

    iput-object p2, p0, LOooO0oO/OooO0o;->OooO00o:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "barcodes.size():"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, LOooO0oO/OooO0o;->OooO00o:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "======"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, LOooO0oO/OooO0o;->OooO00o:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_0

    iget-object v0, p0, LOooO0oO/OooO0o;->OooO0O0:LOooO0oO/OooO0oO;

    iget-object v0, v0, LOooO0oO/OooO0oO;->OooO00o:LOooO0oO/OooO0oo;

    iget-object v0, v0, LOooO0oO/OooO0oo;->OooO0O0:Lcom/xtao/barcodescan/ui/ScanPreviewActivity;

    .line 1
    iget-object v0, v0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0Oo:LOooO0o0/OooO0o0;

    const/4 v1, 0x1

    .line 2
    iget-object v0, v0, LOooO0o0/OooO0o0;->OooOO0:LOooO0O0/OooO0Oo;

    .line 3
    iput-boolean v1, v0, LOooO0O0/OooO0Oo;->OooO0OO:Z

    .line 4
    iget-object v0, p0, LOooO0oO/OooO0o;->OooO0O0:LOooO0oO/OooO0oO;

    iget-object v0, v0, LOooO0oO/OooO0oO;->OooO00o:LOooO0oO/OooO0oo;

    iget-object v0, v0, LOooO0oO/OooO0oo;->OooO0O0:Lcom/xtao/barcodescan/ui/ScanPreviewActivity;

    .line 5
    iget-object v0, v0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO00o:Lcom/xtao/barcodescan/ui/ScanPreviewActivity;

    .line 6
    const-string v1, "\u672a\u627e\u5230\u4e8c\u7ef4\u7801\u6216\u8005\u6761\u5f62\u7801"

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v3, p0, LOooO0oO/OooO0o;->OooO00o:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/mlkit/vision/barcode/common/Barcode;

    invoke-virtual {v4}, Lcom/google/mlkit/vision/barcode/common/Barcode;->getDisplayValue()Ljava/lang/String;

    invoke-virtual {v4}, Lcom/google/mlkit/vision/barcode/common/Barcode;->getRawValue()Ljava/lang/String;

    sget-object v5, Lcom/xtao/barcodescan/module/BarcodeScan;->codeFormats:Ljava/util/HashSet;

    invoke-virtual {v5}, Ljava/util/HashSet;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2

    sget-object v5, Lcom/xtao/barcodescan/module/BarcodeScan;->codeFormats:Ljava/util/HashSet;

    invoke-virtual {v4}, Lcom/google/mlkit/vision/barcode/common/Barcode;->getFormat()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    :cond_2
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    iget-object v3, p0, LOooO0oO/OooO0o;->OooO0O0:LOooO0oO/OooO0oO;

    iget-object v3, v3, LOooO0oO/OooO0oO;->OooO00o:LOooO0oO/OooO0oo;

    iget-object v3, v3, LOooO0oO/OooO0oo;->OooO0O0:Lcom/xtao/barcodescan/ui/ScanPreviewActivity;

    .line 7
    iget-object v3, v3, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0OO:LOooO0o/OooO0OO;

    .line 8
    iget-boolean v3, v3, LOooO0o/OooO0OO;->OooOo00:Z

    if-eqz v3, :cond_4

    .line 9
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x2

    if-lt v3, v4, :cond_4

    iget-object v1, p0, LOooO0oO/OooO0o;->OooO0O0:LOooO0oO/OooO0oO;

    iget-object v1, v1, LOooO0oO/OooO0oO;->OooO00o:LOooO0oO/OooO0oo;

    iget-object v1, v1, LOooO0oO/OooO0oo;->OooO0O0:Lcom/xtao/barcodescan/ui/ScanPreviewActivity;

    new-instance v2, LOooO0oO/OooO0o0;

    invoke-direct {v2, p0, v0}, LOooO0oO/OooO0o0;-><init>(LOooO0oO/OooO0o;Ljava/util/ArrayList;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :cond_4
    new-instance v3, Lcom/alibaba/fastjson/JSONArray;

    invoke-direct {v3}, Lcom/alibaba/fastjson/JSONArray;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/mlkit/vision/barcode/common/Barcode;

    invoke-virtual {v4}, Lcom/google/mlkit/vision/barcode/common/Barcode;->getDisplayValue()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "value:"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v5, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v5}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    :try_start_0
    const-string v6, "codeType"

    invoke-virtual {v4}, Lcom/google/mlkit/vision/barcode/common/Barcode;->getFormat()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v6, "codeValue"

    invoke-virtual {v4}, Lcom/google/mlkit/vision/barcode/common/Barcode;->getDisplayValue()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v6, "valueType"

    invoke-virtual {v4}, Lcom/google/mlkit/vision/barcode/common/Barcode;->getValueType()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v5, v6, v4}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v3, v5}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lcom/alibaba/fastjson/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v4

    invoke-virtual {v4}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_1

    :cond_5
    iget-object v0, p0, LOooO0oO/OooO0o;->OooO0O0:LOooO0oO/OooO0oO;

    iget-object v0, v0, LOooO0oO/OooO0oO;->OooO00o:LOooO0oO/OooO0oo;

    iget-object v0, v0, LOooO0oO/OooO0oo;->OooO0O0:Lcom/xtao/barcodescan/ui/ScanPreviewActivity;

    invoke-virtual {v3}, Lcom/alibaba/fastjson/JSONArray;->toJSONString()Ljava/lang/String;

    move-result-object v1

    .line 10
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3}, Landroid/content/Intent;-><init>()V

    const-string v4, "INTENT_KEY_RESULT_SUCCESS"

    invoke-virtual {v3, v4, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v0, v2, v3}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V

    invoke-virtual {v0}, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO00o()V

    return-void
.end method

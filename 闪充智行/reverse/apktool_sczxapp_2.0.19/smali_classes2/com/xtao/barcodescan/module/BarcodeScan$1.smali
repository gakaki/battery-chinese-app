.class Lcom/xtao/barcodescan/module/BarcodeScan$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LOooO0Oo/OooO0O0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xtao/barcodescan/module/BarcodeScan;->scanBarCode(Landroid/app/Activity;Lcom/alibaba/fastjson/JSONObject;Lcom/xtao/barcodescan/module/ScanResultCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/xtao/barcodescan/module/BarcodeScan;

.field final synthetic val$callback:Lcom/xtao/barcodescan/module/ScanResultCallback;


# direct methods
.method public constructor <init>(Lcom/xtao/barcodescan/module/BarcodeScan;Lcom/xtao/barcodescan/module/ScanResultCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/xtao/barcodescan/module/BarcodeScan$1;->this$0:Lcom/xtao/barcodescan/module/BarcodeScan;

    iput-object p2, p0, Lcom/xtao/barcodescan/module/BarcodeScan$1;->val$callback:Lcom/xtao/barcodescan/module/ScanResultCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityResult(ILandroid/content/Intent;)V
    .locals 2

    const-string v0, "statusCode"

    if-eqz p1, :cond_2

    const/4 v1, 0x1

    if-eq p1, v1, :cond_1

    const/4 p2, 0x2

    if-eq p1, p2, :cond_0

    return-void

    :cond_0
    new-instance p1, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {p1}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    const-string p2, "canceled"

    invoke-virtual {p1, v0, p2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p2, p0, Lcom/xtao/barcodescan/module/BarcodeScan$1;->val$callback:Lcom/xtao/barcodescan/module/ScanResultCallback;

    invoke-virtual {p1}, Lcom/alibaba/fastjson/JSONObject;->toJSONString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Lcom/xtao/barcodescan/module/ScanResultCallback;->onResult(Ljava/lang/String;)V

    return-void

    :cond_1
    const-string p1, "INTENT_KEY_RESULT_ERROR"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {p2}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    invoke-virtual {p2, v0, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/xtao/barcodescan/module/BarcodeScan$1;->val$callback:Lcom/xtao/barcodescan/module/ScanResultCallback;

    invoke-virtual {p2}, Lcom/alibaba/fastjson/JSONObject;->toJSONString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/xtao/barcodescan/module/ScanResultCallback;->onResult(Ljava/lang/String;)V

    return-void

    :cond_2
    const-string p1, "INTENT_KEY_RESULT_SUCCESS"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {p2}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    const-string v1, "success"

    invoke-virtual {p2, v0, v1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p1}, Lcom/alibaba/fastjson/JSONArray;->parseArray(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object p1

    const-string v0, "scanResults"

    invoke-virtual {p2, v0, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/xtao/barcodescan/module/BarcodeScan$1;->val$callback:Lcom/xtao/barcodescan/module/ScanResultCallback;

    invoke-virtual {p2}, Lcom/alibaba/fastjson/JSONObject;->toJSONString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/xtao/barcodescan/module/ScanResultCallback;->onResult(Ljava/lang/String;)V

    return-void
.end method

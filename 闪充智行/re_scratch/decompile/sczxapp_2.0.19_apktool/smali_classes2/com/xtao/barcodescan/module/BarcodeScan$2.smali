.class Lcom/xtao/barcodescan/module/BarcodeScan$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/xtao/barcodescan/module/BarcodeScan;->scanBarCode(Landroid/app/Activity;Ljava/lang/String;Lcom/xtao/barcodescan/module/ScanResultCallback;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/xtao/barcodescan/module/BarcodeScan;

.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$callback:Lcom/xtao/barcodescan/module/ScanResultCallback;

.field final synthetic val$jsonString:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/xtao/barcodescan/module/BarcodeScan;Ljava/lang/String;Landroid/app/Activity;Lcom/xtao/barcodescan/module/ScanResultCallback;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/xtao/barcodescan/module/BarcodeScan$2;->this$0:Lcom/xtao/barcodescan/module/BarcodeScan;

    iput-object p2, p0, Lcom/xtao/barcodescan/module/BarcodeScan$2;->val$jsonString:Ljava/lang/String;

    iput-object p3, p0, Lcom/xtao/barcodescan/module/BarcodeScan$2;->val$activity:Landroid/app/Activity;

    iput-object p4, p0, Lcom/xtao/barcodescan/module/BarcodeScan$2;->val$callback:Lcom/xtao/barcodescan/module/ScanResultCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget-object v0, p0, Lcom/xtao/barcodescan/module/BarcodeScan$2;->val$jsonString:Ljava/lang/String;

    invoke-static {v0}, Lcom/alibaba/fastjson/JSONObject;->parseObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    iget-object v1, p0, Lcom/xtao/barcodescan/module/BarcodeScan$2;->this$0:Lcom/xtao/barcodescan/module/BarcodeScan;

    iget-object v2, p0, Lcom/xtao/barcodescan/module/BarcodeScan$2;->val$activity:Landroid/app/Activity;

    iget-object v3, p0, Lcom/xtao/barcodescan/module/BarcodeScan$2;->val$callback:Lcom/xtao/barcodescan/module/ScanResultCallback;

    invoke-virtual {v1, v2, v0, v3}, Lcom/xtao/barcodescan/module/BarcodeScan;->scanBarCode(Landroid/app/Activity;Lcom/alibaba/fastjson/JSONObject;Lcom/xtao/barcodescan/module/ScanResultCallback;)V

    return-void
.end method

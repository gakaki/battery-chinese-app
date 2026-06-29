.class Lcom/mtxny/ibms/HomeBottomFragment1$9;
.super Ljava/lang/Object;
.source "HomeBottomFragment1.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment1;->showOverdueInfo()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

.field final synthetic val$loginType:I

.field final synthetic val$mLoginId:I

.field final synthetic val$specialAuth:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment1;IILjava/lang/String;)V
    .locals 0

    .line 1331
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$9;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    iput p2, p0, Lcom/mtxny/ibms/HomeBottomFragment1$9;->val$loginType:I

    iput p3, p0, Lcom/mtxny/ibms/HomeBottomFragment1$9;->val$mLoginId:I

    iput-object p4, p0, Lcom/mtxny/ibms/HomeBottomFragment1$9;->val$specialAuth:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1335
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1337
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCommonParams()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 1338
    invoke-static {v0}, Lcom/mtxny/ibms/util/CommonUtils;->getToken(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "token"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1340
    new-instance v1, Lcom/mtxny/ibms/HomeBottomFragment1$9$1;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/HomeBottomFragment1$9$1;-><init>(Lcom/mtxny/ibms/HomeBottomFragment1$9;)V

    const-string v2, "https://app.mtbms.com:883/index.php/app/v1.0/device/queryDevExpireFlag"

    invoke-static {v2, v0, v1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpPost(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

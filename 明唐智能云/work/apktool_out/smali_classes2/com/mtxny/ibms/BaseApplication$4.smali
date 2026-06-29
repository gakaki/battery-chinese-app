.class Lcom/mtxny/ibms/BaseApplication$4;
.super Ljava/lang/Object;
.source "BaseApplication.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/BaseApplication;->initCloudChannel(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/BaseApplication;

.field final synthetic val$pushService:Lcom/alibaba/sdk/android/push/CloudPushService;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/BaseApplication;Lcom/alibaba/sdk/android/push/CloudPushService;)V
    .locals 0

    .line 171
    iput-object p1, p0, Lcom/mtxny/ibms/BaseApplication$4;->this$0:Lcom/mtxny/ibms/BaseApplication;

    iput-object p2, p0, Lcom/mtxny/ibms/BaseApplication$4;->val$pushService:Lcom/alibaba/sdk/android/push/CloudPushService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 174
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/mtxny/ibms/BaseApplication$4;->val$pushService:Lcom/alibaba/sdk/android/push/CloudPushService;

    invoke-interface {v1}, Lcom/alibaba/sdk/android/push/CloudPushService;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " ---- "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/BaseApplication$4;->val$pushService:Lcom/alibaba/sdk/android/push/CloudPushService;

    invoke-interface {v1}, Lcom/alibaba/sdk/android/push/CloudPushService;->getUTDeviceId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "==========\u963f\u91cc\u4e91\u63a8\u9001\uff1a "

    invoke-static {v1, v0}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 175
    iget-object v0, p0, Lcom/mtxny/ibms/BaseApplication$4;->val$pushService:Lcom/alibaba/sdk/android/push/CloudPushService;

    invoke-interface {v0}, Lcom/alibaba/sdk/android/push/CloudPushService;->getDeviceId()Ljava/lang/String;

    move-result-object v0

    const-string v1, "key_aliyun_device_uuid"

    invoke-static {v1, v0}, Lcom/mtxny/ibms/util/PreferenceUtil;->commitString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

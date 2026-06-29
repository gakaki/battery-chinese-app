.class Lcom/mtxny/ibms/NotificationSettings$5;
.super Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;
.source "NotificationSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/NotificationSettings;->setPushSwitch()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/NotificationSettings;

.field final synthetic val$finalPush_switch:I


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/NotificationSettings;I)V
    .locals 0

    .line 124
    iput-object p1, p0, Lcom/mtxny/ibms/NotificationSettings$5;->this$0:Lcom/mtxny/ibms/NotificationSettings;

    iput p2, p0, Lcom/mtxny/ibms/NotificationSettings$5;->val$finalPush_switch:I

    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lokhttp3/Call;Ljava/lang/Exception;)V
    .locals 0

    .line 127
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 128
    iget-object p1, p0, Lcom/mtxny/ibms/NotificationSettings$5;->this$0:Lcom/mtxny/ibms/NotificationSettings;

    const p2, 0x7f0f0243

    invoke-static {p1, p2}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;I)V

    return-void
.end method

.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 124
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/NotificationSettings$5;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 1

    .line 134
    :try_start_0
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 135
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "result"

    .line 136
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "1"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 137
    iget-object p1, p0, Lcom/mtxny/ibms/NotificationSettings$5;->this$0:Lcom/mtxny/ibms/NotificationSettings;

    iget-object p1, p1, Lcom/mtxny/ibms/NotificationSettings;->tvNotificationsettings:Landroid/widget/TextView;

    iget v0, p0, Lcom/mtxny/ibms/NotificationSettings$5;->val$finalPush_switch:I

    if-nez v0, :cond_0

    const v0, 0x7f0800f6

    goto :goto_0

    :cond_0
    const v0, 0x7f0800f8

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 141
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :cond_1
    :goto_1
    return-void
.end method

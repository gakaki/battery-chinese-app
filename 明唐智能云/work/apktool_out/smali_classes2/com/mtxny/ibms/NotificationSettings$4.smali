.class Lcom/mtxny/ibms/NotificationSettings$4;
.super Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;
.source "NotificationSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/NotificationSettings;->getPushSwitch()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/NotificationSettings;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/NotificationSettings;)V
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/mtxny/ibms/NotificationSettings$4;->this$0:Lcom/mtxny/ibms/NotificationSettings;

    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lokhttp3/Call;Ljava/lang/Exception;)V
    .locals 0

    .line 81
    iget-object p1, p0, Lcom/mtxny/ibms/NotificationSettings$4;->this$0:Lcom/mtxny/ibms/NotificationSettings;

    const p2, 0x7f0f0243

    invoke-static {p1, p2}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;I)V

    return-void
.end method

.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 78
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/NotificationSettings$4;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/mtxny/ibms/NotificationSettings$4;->this$0:Lcom/mtxny/ibms/NotificationSettings;

    invoke-static {v0, p1}, Lcom/mtxny/ibms/NotificationSettings;->access$100(Lcom/mtxny/ibms/NotificationSettings;Ljava/lang/String;)V

    return-void
.end method

.class Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginAdapter$1;
.super Ljava/lang/Object;
.source "UniVerifyActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginAdapter;->onBindViewHolder(Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginViewHolder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginAdapter;

.field final synthetic val$info:Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;


# direct methods
.method constructor <init>(Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginAdapter;Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 748
    iput-object p1, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginAdapter$1;->this$0:Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginAdapter;

    iput-object p2, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginAdapter$1;->val$info:Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 751
    iget-object v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginAdapter$1;->val$info:Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;

    invoke-static {v0}, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;->access$900(Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 752
    new-instance v0, Landroid/content/Intent;

    const-string v1, "3rd_party_login_click"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 753
    iget-object v2, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginAdapter$1;->val$info:Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;

    invoke-static {v2}, Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;->access$900(Lio/dcloud/feature/igetui/UniVerifyActivity$ThirdPartyLoginInfo;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "id"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 755
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroidx/localbroadcastmanager/content/LocalBroadcastManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    :cond_0
    return-void
.end method

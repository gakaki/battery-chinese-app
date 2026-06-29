.class Lcom/mtxny/ibms/ListSearchActivity$4;
.super Ljava/lang/Object;
.source "ListSearchActivity.java"

# interfaces
.implements Lcom/chad/library/adapter/base/listener/OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/ListSearchActivity;->initSmartRefreshLayout()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/ListSearchActivity;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/ListSearchActivity;)V
    .locals 0

    .line 221
    iput-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity$4;->this$0:Lcom/mtxny/ibms/ListSearchActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Lcom/chad/library/adapter/base/BaseQuickAdapter;Landroid/view/View;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chad/library/adapter/base/BaseQuickAdapter<",
            "**>;",
            "Landroid/view/View;",
            "I)V"
        }
    .end annotation

    .line 224
    iget-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity$4;->this$0:Lcom/mtxny/ibms/ListSearchActivity;

    invoke-static {p1}, Lcom/mtxny/ibms/ListSearchActivity;->access$300(Lcom/mtxny/ibms/ListSearchActivity;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;

    const/4 p2, 0x0

    const-string p3, "key_login_identity"

    .line 227
    invoke-static {p3, p2}, Lcom/mtxny/ibms/util/PreferenceUtil;->getInt(Ljava/lang/String;I)I

    move-result p3

    const-string v0, "key_login_company_id"

    .line 228
    invoke-static {v0, p2}, Lcom/mtxny/ibms/util/PreferenceUtil;->getInt(Ljava/lang/String;I)I

    move-result p2

    const/4 v0, 0x2

    if-eqz p3, :cond_1

    if-ne p3, v0, :cond_0

    const/4 p3, 0x1

    if-eq p2, p3, :cond_1

    .line 231
    :cond_0
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;->getStatus()Ljava/lang/String;

    move-result-object p2

    const-string p3, "8"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 232
    iget-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity$4;->this$0:Lcom/mtxny/ibms/ListSearchActivity;

    const p2, 0x7f0f02f7

    invoke-virtual {p1, p2}, Lcom/mtxny/ibms/ListSearchActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    return-void

    .line 237
    :cond_1
    new-instance p2, Lcom/mtxny/ibms/bean/DeviceInfoEvent;

    invoke-direct {p2}, Lcom/mtxny/ibms/bean/DeviceInfoEvent;-><init>()V

    .line 238
    invoke-virtual {p2, p1}, Lcom/mtxny/ibms/bean/DeviceInfoEvent;->setData(Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;)V

    .line 239
    invoke-virtual {p2, v0}, Lcom/mtxny/ibms/bean/DeviceInfoEvent;->setType(I)V

    .line 240
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, p2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 242
    iget-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity$4;->this$0:Lcom/mtxny/ibms/ListSearchActivity;

    invoke-virtual {p1}, Lcom/mtxny/ibms/ListSearchActivity;->finish()V

    return-void
.end method

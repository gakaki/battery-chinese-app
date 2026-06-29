.class Lcom/mtxny/ibms/HomeBottomFragment5$2;
.super Ljava/lang/Object;
.source "HomeBottomFragment5.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment5;->onActivityCreated(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/HomeBottomFragment5;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment5;)V
    .locals 0

    .line 98
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment5$2;->this$0:Lcom/mtxny/ibms/HomeBottomFragment5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    const-string p1, "key_login_identity"

    const/4 v0, 0x0

    .line 102
    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/PreferenceUtil;->getInt(Ljava/lang/String;I)I

    move-result p1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    .line 105
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment5$2;->this$0:Lcom/mtxny/ibms/HomeBottomFragment5;

    const v0, 0x7f0f025d

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/HomeBottomFragment5;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    return-void

    .line 110
    :cond_0
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment5$2;->this$0:Lcom/mtxny/ibms/HomeBottomFragment5;

    invoke-virtual {v0}, Lcom/mtxny/ibms/HomeBottomFragment5;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-class v1, Lcom/mtxny/ibms/RepairListBottom;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 111
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment5$2;->this$0:Lcom/mtxny/ibms/HomeBottomFragment5;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/HomeBottomFragment5;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

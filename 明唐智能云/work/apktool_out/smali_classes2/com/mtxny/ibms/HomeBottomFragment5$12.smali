.class Lcom/mtxny/ibms/HomeBottomFragment5$12;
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

    .line 212
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment5$12;->this$0:Lcom/mtxny/ibms/HomeBottomFragment5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 215
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment5$12;->this$0:Lcom/mtxny/ibms/HomeBottomFragment5;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment5;->access$100(Lcom/mtxny/ibms/HomeBottomFragment5;)V

    .line 216
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment5$12;->this$0:Lcom/mtxny/ibms/HomeBottomFragment5;

    invoke-virtual {p1}, Lcom/mtxny/ibms/HomeBottomFragment5;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/CommonUtils;->logoutToLogin(Landroid/content/Context;)V

    return-void
.end method

.class Lcom/mtxny/ibms/HomeBottomFragment4$6;
.super Ljava/lang/Object;
.source "HomeBottomFragment4.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment4;->showBtTips()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/HomeBottomFragment4;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment4;)V
    .locals 0

    .line 523
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4$6;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 526
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4$6;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    invoke-virtual {v0}, Lcom/mtxny/ibms/HomeBottomFragment4;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment4$6;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    const v2, 0x7f0f02af

    invoke-virtual {v1, v2}, Lcom/mtxny/ibms/HomeBottomFragment4;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

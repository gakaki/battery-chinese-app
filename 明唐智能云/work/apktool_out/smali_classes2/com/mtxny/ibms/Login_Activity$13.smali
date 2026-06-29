.class Lcom/mtxny/ibms/Login_Activity$13;
.super Ljava/lang/Object;
.source "Login_Activity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/Login_Activity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/Login_Activity;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/Login_Activity;)V
    .locals 0

    .line 338
    iput-object p1, p0, Lcom/mtxny/ibms/Login_Activity$13;->this$0:Lcom/mtxny/ibms/Login_Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 341
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$13;->this$0:Lcom/mtxny/ibms/Login_Activity;

    invoke-static {p1}, Lcom/mtxny/ibms/Login_Activity;->access$100(Lcom/mtxny/ibms/Login_Activity;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-nez p1, :cond_0

    .line 342
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$13;->this$0:Lcom/mtxny/ibms/Login_Activity;

    const v0, 0x7f0f02f3

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/Login_Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    goto :goto_0

    .line 344
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$13;->this$0:Lcom/mtxny/ibms/Login_Activity;

    invoke-static {p1}, Lcom/mtxny/ibms/Login_Activity;->access$200(Lcom/mtxny/ibms/Login_Activity;)Landroid/widget/PopupWindow;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 345
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$13;->this$0:Lcom/mtxny/ibms/Login_Activity;

    invoke-static {p1}, Lcom/mtxny/ibms/Login_Activity;->access$200(Lcom/mtxny/ibms/Login_Activity;)Landroid/widget/PopupWindow;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    goto :goto_0

    :cond_1
    const/16 p1, 0x64

    .line 347
    iget-object v0, p0, Lcom/mtxny/ibms/Login_Activity$13;->this$0:Lcom/mtxny/ibms/Login_Activity;

    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/CommonUtils;->dp2px(ILandroid/content/Context;)I

    move-result p1

    .line 349
    iget-object v0, p0, Lcom/mtxny/ibms/Login_Activity$13;->this$0:Lcom/mtxny/ibms/Login_Activity;

    invoke-static {v0}, Lcom/mtxny/ibms/Login_Activity;->access$200(Lcom/mtxny/ibms/Login_Activity;)Landroid/widget/PopupWindow;

    move-result-object v0

    iget-object v1, p0, Lcom/mtxny/ibms/Login_Activity$13;->this$0:Lcom/mtxny/ibms/Login_Activity;

    iget-object v1, v1, Lcom/mtxny/ibms/Login_Activity;->rl_login_user:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    rsub-int/lit8 p1, p1, -0xa

    invoke-virtual {v0, v1, v2, p1}, Landroid/widget/PopupWindow;->showAsDropDown(Landroid/view/View;II)V

    :goto_0
    return-void
.end method

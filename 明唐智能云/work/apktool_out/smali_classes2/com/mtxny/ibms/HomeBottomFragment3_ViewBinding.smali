.class public Lcom/mtxny/ibms/HomeBottomFragment3_ViewBinding;
.super Ljava/lang/Object;
.source "HomeBottomFragment3_ViewBinding.java"

# interfaces
.implements Lbutterknife/Unbinder;


# instance fields
.field private target:Lcom/mtxny/ibms/HomeBottomFragment3;

.field private view7f09016e:Landroid/view/View;


# direct methods
.method public constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment3;Landroid/view/View;)V
    .locals 4

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment3_ViewBinding;->target:Lcom/mtxny/ibms/HomeBottomFragment3;

    const v0, 0x7f09016e

    const-string v1, "field \'ivScan\' and method \'onClick\'"

    .line 27
    invoke-static {p2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredView(Landroid/view/View;ILjava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 28
    const-class v2, Landroid/widget/ImageView;

    const-string v3, "field \'ivScan\'"

    invoke-static {v1, v0, v3, v2}, Lbutterknife/internal/Utils;->castView(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p1, Lcom/mtxny/ibms/HomeBottomFragment3;->ivScan:Landroid/widget/ImageView;

    .line 29
    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment3_ViewBinding;->view7f09016e:Landroid/view/View;

    .line 30
    new-instance v0, Lcom/mtxny/ibms/HomeBottomFragment3_ViewBinding$1;

    invoke-direct {v0, p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment3_ViewBinding$1;-><init>(Lcom/mtxny/ibms/HomeBottomFragment3_ViewBinding;Lcom/mtxny/ibms/HomeBottomFragment3;)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 36
    const-class v0, Landroid/widget/ProgressBar;

    const v1, 0x7f09020e

    const-string v2, "field \'progressBar\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p1, Lcom/mtxny/ibms/HomeBottomFragment3;->progressBar:Landroid/widget/ProgressBar;

    .line 37
    const-class v0, Landroid/widget/EditText;

    const v1, 0x7f090107

    const-string v2, "field \'etSearch\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p1, Lcom/mtxny/ibms/HomeBottomFragment3;->etSearch:Landroid/widget/EditText;

    .line 38
    const-class v0, Landroid/widget/RelativeLayout;

    const v1, 0x7f09022c

    const-string v2, "field \'rlAlertDetail\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p1, Lcom/mtxny/ibms/HomeBottomFragment3;->rlAlertDetail:Landroid/widget/RelativeLayout;

    .line 39
    const-class v0, Landroid/widget/RelativeLayout;

    const v1, 0x7f090238

    const-string v2, "field \'rlRoot\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/widget/RelativeLayout;

    iput-object p2, p1, Lcom/mtxny/ibms/HomeBottomFragment3;->rlRoot:Landroid/widget/RelativeLayout;

    return-void
.end method


# virtual methods
.method public unbind()V
    .locals 2

    .line 45
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment3_ViewBinding;->target:Lcom/mtxny/ibms/HomeBottomFragment3;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 47
    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment3_ViewBinding;->target:Lcom/mtxny/ibms/HomeBottomFragment3;

    .line 49
    iput-object v1, v0, Lcom/mtxny/ibms/HomeBottomFragment3;->ivScan:Landroid/widget/ImageView;

    .line 50
    iput-object v1, v0, Lcom/mtxny/ibms/HomeBottomFragment3;->progressBar:Landroid/widget/ProgressBar;

    .line 51
    iput-object v1, v0, Lcom/mtxny/ibms/HomeBottomFragment3;->etSearch:Landroid/widget/EditText;

    .line 52
    iput-object v1, v0, Lcom/mtxny/ibms/HomeBottomFragment3;->rlAlertDetail:Landroid/widget/RelativeLayout;

    .line 53
    iput-object v1, v0, Lcom/mtxny/ibms/HomeBottomFragment3;->rlRoot:Landroid/widget/RelativeLayout;

    .line 55
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment3_ViewBinding;->view7f09016e:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 56
    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment3_ViewBinding;->view7f09016e:Landroid/view/View;

    return-void

    .line 46
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bindings already cleared."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

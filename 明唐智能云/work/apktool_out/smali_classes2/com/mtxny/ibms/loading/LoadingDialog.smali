.class public Lcom/mtxny/ibms/loading/LoadingDialog;
.super Lcom/mtxny/ibms/loading/BaseDialog;
.source "LoadingDialog.java"


# static fields
.field private static mDialog:Lcom/mtxny/ibms/loading/LoadingDialog;


# instance fields
.field private mTipTextView:Landroid/widget/TextView;


# direct methods
.method private constructor <init>(Landroid/content/Context;Z)V
    .locals 1

    const v0, 0x7f1000c6

    .line 57
    invoke-direct {p0, p1, v0}, Lcom/mtxny/ibms/loading/BaseDialog;-><init>(Landroid/content/Context;I)V

    .line 58
    invoke-virtual {p0, p2}, Lcom/mtxny/ibms/loading/LoadingDialog;->setCanceledOnTouchOutside(Z)V

    .line 59
    invoke-virtual {p0, p2}, Lcom/mtxny/ibms/loading/LoadingDialog;->setCancelable(Z)V

    return-void
.end method

.method public static gone()V
    .locals 1

    .line 40
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->isShow()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 41
    sget-object v0, Lcom/mtxny/ibms/loading/LoadingDialog;->mDialog:Lcom/mtxny/ibms/loading/LoadingDialog;

    invoke-virtual {v0}, Lcom/mtxny/ibms/loading/LoadingDialog;->dismiss()V

    const/4 v0, 0x0

    .line 42
    sput-object v0, Lcom/mtxny/ibms/loading/LoadingDialog;->mDialog:Lcom/mtxny/ibms/loading/LoadingDialog;

    :cond_0
    return-void
.end method

.method public static isShow()Z
    .locals 1

    .line 53
    sget-object v0, Lcom/mtxny/ibms/loading/LoadingDialog;->mDialog:Lcom/mtxny/ibms/loading/LoadingDialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/mtxny/ibms/loading/LoadingDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static show(Landroid/content/Context;IZLandroid/content/DialogInterface$OnClickListener;)V
    .locals 1

    .line 22
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 23
    invoke-static {p0, p1, p2, p3}, Lcom/mtxny/ibms/loading/LoadingDialog;->show(Landroid/content/Context;Ljava/lang/String;ZLandroid/content/DialogInterface$OnClickListener;)V

    return-void
.end method

.method public static show(Landroid/content/Context;Ljava/lang/String;ZLandroid/content/DialogInterface$OnClickListener;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    .line 31
    :cond_0
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 33
    new-instance v0, Lcom/mtxny/ibms/loading/LoadingDialog;

    invoke-direct {v0, p0, p2}, Lcom/mtxny/ibms/loading/LoadingDialog;-><init>(Landroid/content/Context;Z)V

    sput-object v0, Lcom/mtxny/ibms/loading/LoadingDialog;->mDialog:Lcom/mtxny/ibms/loading/LoadingDialog;

    .line 34
    invoke-virtual {v0, p3}, Lcom/mtxny/ibms/loading/LoadingDialog;->show(Landroid/content/DialogInterface$OnClickListener;)V

    .line 35
    sget-object p0, Lcom/mtxny/ibms/loading/LoadingDialog;->mDialog:Lcom/mtxny/ibms/loading/LoadingDialog;

    invoke-virtual {p0}, Lcom/mtxny/ibms/loading/LoadingDialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    const p2, 0x7f100215

    invoke-virtual {p0, p2}, Landroid/view/Window;->setWindowAnimations(I)V

    .line 36
    sget-object p0, Lcom/mtxny/ibms/loading/LoadingDialog;->mDialog:Lcom/mtxny/ibms/loading/LoadingDialog;

    invoke-direct {p0, p1}, Lcom/mtxny/ibms/loading/LoadingDialog;->updateUI(Ljava/lang/String;)V

    return-void
.end method

.method public static update(Ljava/lang/String;)V
    .locals 1

    .line 47
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->isShow()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 48
    sget-object v0, Lcom/mtxny/ibms/loading/LoadingDialog;->mDialog:Lcom/mtxny/ibms/loading/LoadingDialog;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/loading/LoadingDialog;->updateUI(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private updateUI(Ljava/lang/String;)V
    .locals 1

    .line 83
    iget-object v0, p0, Lcom/mtxny/ibms/loading/LoadingDialog;->mTipTextView:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 87
    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p1, :cond_1

    .line 89
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-gtz p1, :cond_2

    .line 90
    :cond_1
    iget-object p1, p0, Lcom/mtxny/ibms/loading/LoadingDialog;->mTipTextView:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_2
    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .locals 2

    .line 75
    iget-object v0, p0, Lcom/mtxny/ibms/loading/LoadingDialog;->mOnClickListener:Landroid/content/DialogInterface$OnClickListener;

    if-nez v0, :cond_0

    .line 76
    invoke-super {p0}, Lcom/mtxny/ibms/loading/BaseDialog;->onBackPressed()V

    goto :goto_0

    .line 78
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/loading/LoadingDialog;->mOnClickListener:Landroid/content/DialogInterface$OnClickListener;

    const/4 v1, 0x0

    invoke-interface {v0, p0, v1}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    :goto_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 64
    invoke-super {p0, p1}, Lcom/mtxny/ibms/loading/BaseDialog;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c00a5

    .line 65
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/loading/LoadingDialog;->setContentView(I)V

    const p1, 0x7f090306

    .line 66
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/loading/LoadingDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mtxny/ibms/loading/LoadingDialog;->mTipTextView:Landroid/widget/TextView;

    const p1, 0x7f090152

    .line 68
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/loading/LoadingDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 69
    invoke-virtual {p0}, Lcom/mtxny/ibms/loading/LoadingDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f01002f

    invoke-static {v0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method

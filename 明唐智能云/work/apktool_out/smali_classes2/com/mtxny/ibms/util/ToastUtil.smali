.class public Lcom/mtxny/ibms/util/ToastUtil;
.super Ljava/lang/Object;
.source "ToastUtil.java"


# static fields
.field private static mToast:Landroid/widget/Toast;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static dismiss()V
    .locals 1

    .line 69
    sget-object v0, Lcom/mtxny/ibms/util/ToastUtil;->mToast:Landroid/widget/Toast;

    if-eqz v0, :cond_0

    .line 70
    invoke-virtual {v0}, Landroid/widget/Toast;->cancel()V

    :cond_0
    return-void
.end method

.method public static showMsg(Landroid/content/Context;I)V
    .locals 0

    if-nez p0, :cond_0

    return-void

    .line 41
    :cond_0
    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    .line 42
    invoke-static {p0}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    return-void
.end method

.method public static showMsg(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 46
    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    return-void
.end method

.method public static showMsg(Ljava/lang/String;)V
    .locals 3

    if-eqz p0, :cond_2

    .line 19
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 22
    :cond_0
    sget-object v0, Lcom/mtxny/ibms/util/ToastUtil;->mToast:Landroid/widget/Toast;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 23
    invoke-virtual {v0}, Landroid/widget/Toast;->cancel()V

    .line 24
    sput-object v1, Lcom/mtxny/ibms/util/ToastUtil;->mToast:Landroid/widget/Toast;

    .line 26
    :cond_1
    new-instance v0, Landroid/widget/Toast;

    sget-object v2, Lcom/mtxny/ibms/BaseApplication;->instance:Lcom/mtxny/ibms/BaseApplication;

    invoke-virtual {v2}, Lcom/mtxny/ibms/BaseApplication;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/widget/Toast;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/mtxny/ibms/util/ToastUtil;->mToast:Landroid/widget/Toast;

    .line 27
    sget-object v0, Lcom/mtxny/ibms/BaseApplication;->instance:Lcom/mtxny/ibms/BaseApplication;

    .line 28
    invoke-virtual {v0}, Lcom/mtxny/ibms/BaseApplication;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 27
    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v2, 0x7f0c008d

    .line 28
    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    const v1, 0x7f090355

    .line 29
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 30
    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 31
    sget-object p0, Lcom/mtxny/ibms/util/ToastUtil;->mToast:Landroid/widget/Toast;

    invoke-virtual {p0, v0}, Landroid/widget/Toast;->setView(Landroid/view/View;)V

    .line 32
    sget-object p0, Lcom/mtxny/ibms/util/ToastUtil;->mToast:Landroid/widget/Toast;

    const/16 v0, 0x77

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1}, Landroid/widget/Toast;->setGravity(III)V

    .line 33
    sget-object p0, Lcom/mtxny/ibms/util/ToastUtil;->mToast:Landroid/widget/Toast;

    invoke-virtual {p0, v1}, Landroid/widget/Toast;->setDuration(I)V

    .line 34
    sget-object p0, Lcom/mtxny/ibms/util/ToastUtil;->mToast:Landroid/widget/Toast;

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_2
    :goto_0
    return-void
.end method

.method public static showMsgCenter(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_2

    .line 50
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    .line 53
    :cond_0
    sget-object p0, Lcom/mtxny/ibms/util/ToastUtil;->mToast:Landroid/widget/Toast;

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    .line 54
    invoke-virtual {p0}, Landroid/widget/Toast;->cancel()V

    .line 55
    sput-object v0, Lcom/mtxny/ibms/util/ToastUtil;->mToast:Landroid/widget/Toast;

    .line 57
    :cond_1
    new-instance p0, Landroid/widget/Toast;

    sget-object v1, Lcom/mtxny/ibms/BaseApplication;->instance:Lcom/mtxny/ibms/BaseApplication;

    invoke-virtual {v1}, Lcom/mtxny/ibms/BaseApplication;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {p0, v1}, Landroid/widget/Toast;-><init>(Landroid/content/Context;)V

    sput-object p0, Lcom/mtxny/ibms/util/ToastUtil;->mToast:Landroid/widget/Toast;

    .line 58
    sget-object p0, Lcom/mtxny/ibms/BaseApplication;->instance:Lcom/mtxny/ibms/BaseApplication;

    .line 59
    invoke-virtual {p0}, Lcom/mtxny/ibms/BaseApplication;->getContext()Landroid/content/Context;

    move-result-object p0

    .line 58
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    const v1, 0x7f0c008d

    .line 59
    invoke-virtual {p0, v1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/LinearLayout;

    const v0, 0x7f090355

    .line 60
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 61
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 62
    sget-object p1, Lcom/mtxny/ibms/util/ToastUtil;->mToast:Landroid/widget/Toast;

    invoke-virtual {p1, p0}, Landroid/widget/Toast;->setView(Landroid/view/View;)V

    .line 63
    sget-object p0, Lcom/mtxny/ibms/util/ToastUtil;->mToast:Landroid/widget/Toast;

    const/16 p1, 0x11

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, v0}, Landroid/widget/Toast;->setGravity(III)V

    .line 64
    sget-object p0, Lcom/mtxny/ibms/util/ToastUtil;->mToast:Landroid/widget/Toast;

    invoke-virtual {p0, v0}, Landroid/widget/Toast;->setDuration(I)V

    .line 65
    sget-object p0, Lcom/mtxny/ibms/util/ToastUtil;->mToast:Landroid/widget/Toast;

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_2
    :goto_0
    return-void
.end method

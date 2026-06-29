.class Lcom/mtxny/ibms/HomeBottomFragment5$15;
.super Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;
.source "HomeBottomFragment5.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment5;->getAppVersion()V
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

    .line 256
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment5$15;->this$0:Lcom/mtxny/ibms/HomeBottomFragment5;

    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic lambda$onResponse$0$HomeBottomFragment5$15(Landroid/app/Dialog;Lcom/mtxny/ibms/bean/VersionBean;Landroid/view/View;)V
    .locals 0

    .line 284
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 285
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment5$15;->this$0:Lcom/mtxny/ibms/HomeBottomFragment5;

    invoke-static {p1, p2}, Lcom/mtxny/ibms/HomeBottomFragment5;->access$200(Lcom/mtxny/ibms/HomeBottomFragment5;Lcom/mtxny/ibms/bean/VersionBean;)V

    return-void
.end method

.method public synthetic lambda$onResponse$1$HomeBottomFragment5$15(Landroid/app/Dialog;Landroid/view/View;)V
    .locals 0

    .line 291
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 292
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment5$15;->this$0:Lcom/mtxny/ibms/HomeBottomFragment5;

    const/4 p2, 0x1

    iput-boolean p2, p1, Lcom/mtxny/ibms/HomeBottomFragment5;->ignore:Z

    return-void
.end method

.method public onFailure(Lokhttp3/Call;Ljava/lang/Exception;)V
    .locals 0

    .line 259
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 260
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment5$15;->this$0:Lcom/mtxny/ibms/HomeBottomFragment5;

    invoke-virtual {p1}, Lcom/mtxny/ibms/HomeBottomFragment5;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const p2, 0x7f0f0243

    invoke-static {p1, p2}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;I)V

    return-void
.end method

.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 256
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment5$15;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 5

    .line 265
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 267
    :try_start_0
    const-class v0, Lcom/mtxny/ibms/bean/VersionBean;

    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/GsonUtil;->GsonToBean(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/bean/VersionBean;

    if-nez p1, :cond_0

    .line 269
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 270
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment5$15;->this$0:Lcom/mtxny/ibms/HomeBottomFragment5;

    invoke-virtual {p1}, Lcom/mtxny/ibms/HomeBottomFragment5;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const v0, 0x7f0f0243

    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;I)V

    return-void

    .line 273
    :cond_0
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/VersionBean;->getResult()Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 274
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment5$15;->this$0:Lcom/mtxny/ibms/HomeBottomFragment5;

    invoke-virtual {v0}, Lcom/mtxny/ibms/HomeBottomFragment5;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/mtxny/ibms/util/CommonUtils;->getVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/VersionBean;->getData()Lcom/mtxny/ibms/bean/VersionBean$DataBean;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/VersionBean$DataBean;->getVersion()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 277
    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment5$15;->this$0:Lcom/mtxny/ibms/HomeBottomFragment5;

    invoke-virtual {v1}, Lcom/mtxny/ibms/HomeBottomFragment5;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 278
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 279
    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment5$15;->this$0:Lcom/mtxny/ibms/HomeBottomFragment5;

    invoke-virtual {v2}, Lcom/mtxny/ibms/HomeBottomFragment5;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f0c0068

    const/4 v4, 0x0

    invoke-static {v2, v3, v4}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 280
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    const v2, 0x7f0901d0

    .line 281
    invoke-virtual {v0, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 282
    iget-object v3, p0, Lcom/mtxny/ibms/HomeBottomFragment5$15;->this$0:Lcom/mtxny/ibms/HomeBottomFragment5;

    const v4, 0x7f0f0083

    invoke-virtual {v3, v4}, Lcom/mtxny/ibms/HomeBottomFragment5;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v2, 0x7f09027b

    .line 283
    invoke-virtual {v0, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    new-instance v3, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment5$15$-uxZFgYEJ6a0WIv46iNwmNccYKs;

    invoke-direct {v3, p0, v0, p1}, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment5$15$-uxZFgYEJ6a0WIv46iNwmNccYKs;-><init>(Lcom/mtxny/ibms/HomeBottomFragment5$15;Landroid/app/Dialog;Lcom/mtxny/ibms/bean/VersionBean;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0900c1

    .line 288
    invoke-virtual {v0, p1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 289
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 290
    new-instance v2, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment5$15$dpnyGND62h5Uwl1zdXhV6WJWlbk;

    invoke-direct {v2, p0, v0}, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment5$15$dpnyGND62h5Uwl1zdXhV6WJWlbk;-><init>(Lcom/mtxny/ibms/HomeBottomFragment5$15;Landroid/app/Dialog;)V

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0900f0

    .line 294
    invoke-virtual {v0, p1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 296
    :cond_1
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment5$15;->this$0:Lcom/mtxny/ibms/HomeBottomFragment5;

    const v0, 0x7f0f0244

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/HomeBottomFragment5;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    goto :goto_0

    .line 299
    :cond_2
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/VersionBean;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 302
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

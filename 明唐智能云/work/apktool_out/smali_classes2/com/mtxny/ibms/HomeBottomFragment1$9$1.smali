.class Lcom/mtxny/ibms/HomeBottomFragment1$9$1;
.super Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;
.source "HomeBottomFragment1.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment1$9;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mtxny/ibms/HomeBottomFragment1$9;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment1$9;)V
    .locals 0

    .line 1340
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$9$1;->this$1:Lcom/mtxny/ibms/HomeBottomFragment1$9;

    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lokhttp3/Call;Ljava/lang/Exception;)V
    .locals 0

    return-void
.end method

.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 1340
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment1$9$1;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 5

    .line 1348
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "------onResponse------"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "test"

    invoke-static {v1, v0}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 1350
    :try_start_0
    const-class v0, Lcom/mtxny/ibms/bean/OverduInfoBean;

    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/GsonUtil;->GsonToBean(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/bean/OverduInfoBean;

    if-nez p1, :cond_0

    return-void

    .line 1353
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1$9$1;->this$1:Lcom/mtxny/ibms/HomeBottomFragment1$9;

    iget-object v0, v0, Lcom/mtxny/ibms/HomeBottomFragment1$9;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-virtual {v0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/HomeBottom;

    .line 1354
    invoke-virtual {v0}, Lcom/mtxny/ibms/HomeBottom;->isUpdateDialogShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 1358
    :cond_1
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/OverduInfoBean;->getResult()Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1359
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/OverduInfoBean;->getData()Lcom/mtxny/ibms/bean/OverduInfoBean$DataBean;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/OverduInfoBean$DataBean;->getTotal()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 1360
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/OverduInfoBean;->getData()Lcom/mtxny/ibms/bean/OverduInfoBean$DataBean;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/OverduInfoBean$DataBean;->getPopFlag()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    if-lez v0, :cond_3

    const/4 v1, 0x1

    if-ne p1, v1, :cond_3

    .line 1363
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$9$1;->this$1:Lcom/mtxny/ibms/HomeBottomFragment1$9;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment1$9;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    new-instance v2, Lcom/mtxny/ibms/widget/IosDialog;

    iget-object v3, p0, Lcom/mtxny/ibms/HomeBottomFragment1$9$1;->this$1:Lcom/mtxny/ibms/HomeBottomFragment1$9;

    iget-object v3, v3, Lcom/mtxny/ibms/HomeBottomFragment1$9;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-virtual {v3}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    const v4, 0x7f100217

    invoke-direct {v2, v3, v4}, Lcom/mtxny/ibms/widget/IosDialog;-><init>(Landroid/content/Context;I)V

    invoke-static {p1, v2}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$1202(Lcom/mtxny/ibms/HomeBottomFragment1;Lcom/mtxny/ibms/widget/IosDialog;)Lcom/mtxny/ibms/widget/IosDialog;

    .line 1364
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$9$1;->this$1:Lcom/mtxny/ibms/HomeBottomFragment1$9;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment1$9;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$1200(Lcom/mtxny/ibms/HomeBottomFragment1;)Lcom/mtxny/ibms/widget/IosDialog;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/mtxny/ibms/HomeBottomFragment1$9$1;->this$1:Lcom/mtxny/ibms/HomeBottomFragment1$9;

    iget-object v3, v3, Lcom/mtxny/ibms/HomeBottomFragment1$9;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    const v4, 0x7f0f02fb

    invoke-virtual {v3, v4}, Lcom/mtxny/ibms/HomeBottomFragment1;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1$9$1;->this$1:Lcom/mtxny/ibms/HomeBottomFragment1$9;

    iget-object v0, v0, Lcom/mtxny/ibms/HomeBottomFragment1$9;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    const v3, 0x7f0f02fd

    invoke-virtual {v0, v3}, Lcom/mtxny/ibms/HomeBottomFragment1;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/widget/IosDialog;->setTv(Ljava/lang/String;)V

    .line 1365
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$9$1;->this$1:Lcom/mtxny/ibms/HomeBottomFragment1$9;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment1$9;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$1200(Lcom/mtxny/ibms/HomeBottomFragment1;)Lcom/mtxny/ibms/widget/IosDialog;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/mtxny/ibms/widget/IosDialog;->setCanceledOnTouchOutside(Z)V

    .line 1366
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$9$1;->this$1:Lcom/mtxny/ibms/HomeBottomFragment1$9;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment1$9;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$1200(Lcom/mtxny/ibms/HomeBottomFragment1;)Lcom/mtxny/ibms/widget/IosDialog;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/mtxny/ibms/widget/IosDialog;->setCancelable(Z)V

    .line 1367
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$9$1;->this$1:Lcom/mtxny/ibms/HomeBottomFragment1$9;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment1$9;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$1200(Lcom/mtxny/ibms/HomeBottomFragment1;)Lcom/mtxny/ibms/widget/IosDialog;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/widget/IosDialog;->getTextView()Landroid/widget/TextView;

    move-result-object p1

    const/4 v0, 0x3

    .line 1369
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v0, 0x41600000    # 14.0f

    .line 1370
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1371
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {p1}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1372
    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment1$9$1;->this$1:Lcom/mtxny/ibms/HomeBottomFragment1$9;

    iget-object v2, v2, Lcom/mtxny/ibms/HomeBottomFragment1$9;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-virtual {v2}, Lcom/mtxny/ibms/HomeBottomFragment1;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {v2, v3}, Lcom/mtxny/ibms/util/DensityUtil;->dip2px(Landroid/content/Context;F)I

    move-result v2

    iput v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 1373
    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment1$9$1;->this$1:Lcom/mtxny/ibms/HomeBottomFragment1$9;

    iget-object v2, v2, Lcom/mtxny/ibms/HomeBottomFragment1$9;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-virtual {v2}, Lcom/mtxny/ibms/HomeBottomFragment1;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v3}, Lcom/mtxny/ibms/util/DensityUtil;->dip2px(Landroid/content/Context;F)I

    move-result v2

    iput v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 1374
    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment1$9$1;->this$1:Lcom/mtxny/ibms/HomeBottomFragment1$9;

    iget-object v2, v2, Lcom/mtxny/ibms/HomeBottomFragment1$9;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-virtual {v2}, Lcom/mtxny/ibms/HomeBottomFragment1;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v3}, Lcom/mtxny/ibms/util/DensityUtil;->dip2px(Landroid/content/Context;F)I

    move-result v2

    iput v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 1375
    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment1$9$1;->this$1:Lcom/mtxny/ibms/HomeBottomFragment1$9;

    iget-object v2, v2, Lcom/mtxny/ibms/HomeBottomFragment1$9;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-virtual {v2}, Lcom/mtxny/ibms/HomeBottomFragment1;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v3}, Lcom/mtxny/ibms/util/DensityUtil;->dip2px(Landroid/content/Context;F)I

    move-result v2

    iput v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 1376
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1378
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$9$1;->this$1:Lcom/mtxny/ibms/HomeBottomFragment1$9;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment1$9;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$1200(Lcom/mtxny/ibms/HomeBottomFragment1;)Lcom/mtxny/ibms/widget/IosDialog;

    move-result-object p1

    const v0, 0x7f0900b4

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/widget/IosDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 1379
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1$9$1;->this$1:Lcom/mtxny/ibms/HomeBottomFragment1$9;

    iget-object v0, v0, Lcom/mtxny/ibms/HomeBottomFragment1$9;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-static {v0}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$1200(Lcom/mtxny/ibms/HomeBottomFragment1;)Lcom/mtxny/ibms/widget/IosDialog;

    move-result-object v0

    const v2, 0x7f0900b7

    invoke-virtual {v0, v2}, Lcom/mtxny/ibms/widget/IosDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    const/4 v2, 0x0

    .line 1380
    invoke-virtual {p1, v2}, Landroid/widget/Button;->setVisibility(I)V

    const/high16 v3, 0x41800000    # 16.0f

    .line 1381
    invoke-virtual {p1, v3}, Landroid/widget/Button;->setTextSize(F)V

    .line 1382
    invoke-virtual {v0, v3}, Landroid/widget/Button;->setTextSize(F)V

    .line 1383
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$9$1;->this$1:Lcom/mtxny/ibms/HomeBottomFragment1$9;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment1$9;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$1200(Lcom/mtxny/ibms/HomeBottomFragment1;)Lcom/mtxny/ibms/widget/IosDialog;

    move-result-object p1

    const v3, 0x7f0900f0

    invoke-virtual {p1, v3}, Lcom/mtxny/ibms/widget/IosDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1384
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$9$1;->this$1:Lcom/mtxny/ibms/HomeBottomFragment1$9;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment1$9;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$1200(Lcom/mtxny/ibms/HomeBottomFragment1;)Lcom/mtxny/ibms/widget/IosDialog;

    move-result-object p1

    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment1$9$1;->this$1:Lcom/mtxny/ibms/HomeBottomFragment1$9;

    iget-object v2, v2, Lcom/mtxny/ibms/HomeBottomFragment1$9;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    const v3, 0x7f0f02d4

    invoke-virtual {v2, v3}, Lcom/mtxny/ibms/HomeBottomFragment1;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/mtxny/ibms/widget/IosDialog;->setButton_cancel(Ljava/lang/String;)V

    .line 1385
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$9$1;->this$1:Lcom/mtxny/ibms/HomeBottomFragment1$9;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment1$9;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$1200(Lcom/mtxny/ibms/HomeBottomFragment1;)Lcom/mtxny/ibms/widget/IosDialog;

    move-result-object p1

    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment1$9$1;->this$1:Lcom/mtxny/ibms/HomeBottomFragment1$9;

    iget-object v2, v2, Lcom/mtxny/ibms/HomeBottomFragment1$9;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    const v3, 0x7f0f02d2

    invoke-virtual {v2, v3}, Lcom/mtxny/ibms/HomeBottomFragment1;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/mtxny/ibms/widget/IosDialog;->setButton_confirm(Ljava/lang/String;)V

    .line 1386
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$9$1;->this$1:Lcom/mtxny/ibms/HomeBottomFragment1$9;

    iget p1, p1, Lcom/mtxny/ibms/HomeBottomFragment1$9;->val$loginType:I

    const/4 v2, 0x2

    if-ne p1, v2, :cond_2

    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$9$1;->this$1:Lcom/mtxny/ibms/HomeBottomFragment1$9;

    iget p1, p1, Lcom/mtxny/ibms/HomeBottomFragment1$9;->val$mLoginId:I

    if-eq p1, v1, :cond_2

    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$9$1;->this$1:Lcom/mtxny/ibms/HomeBottomFragment1$9;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment1$9;->val$specialAuth:Ljava/lang/String;

    const-string v1, "renew"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_2

    const/16 p1, 0x8

    .line 1387
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setVisibility(I)V

    .line 1389
    :cond_2
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$9$1;->this$1:Lcom/mtxny/ibms/HomeBottomFragment1$9;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment1$9;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$1200(Lcom/mtxny/ibms/HomeBottomFragment1;)Lcom/mtxny/ibms/widget/IosDialog;

    move-result-object p1

    new-instance v0, Lcom/mtxny/ibms/HomeBottomFragment1$9$1$1;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/HomeBottomFragment1$9$1$1;-><init>(Lcom/mtxny/ibms/HomeBottomFragment1$9$1;)V

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/widget/IosDialog;->setOnCancelListener(Landroid/view/View$OnClickListener;)V

    .line 1398
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$9$1;->this$1:Lcom/mtxny/ibms/HomeBottomFragment1$9;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment1$9;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$1200(Lcom/mtxny/ibms/HomeBottomFragment1;)Lcom/mtxny/ibms/widget/IosDialog;

    move-result-object p1

    new-instance v0, Lcom/mtxny/ibms/HomeBottomFragment1$9$1$2;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/HomeBottomFragment1$9$1$2;-><init>(Lcom/mtxny/ibms/HomeBottomFragment1$9$1;)V

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/widget/IosDialog;->setOnConfirmListener(Landroid/view/View$OnClickListener;)V

    .line 1408
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$9$1;->this$1:Lcom/mtxny/ibms/HomeBottomFragment1$9;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment1$9;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$1200(Lcom/mtxny/ibms/HomeBottomFragment1;)Lcom/mtxny/ibms/widget/IosDialog;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/widget/IosDialog;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1413
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_3
    :goto_0
    return-void
.end method

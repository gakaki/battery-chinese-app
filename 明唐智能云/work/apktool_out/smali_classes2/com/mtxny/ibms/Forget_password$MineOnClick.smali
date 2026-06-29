.class Lcom/mtxny/ibms/Forget_password$MineOnClick;
.super Ljava/lang/Object;
.source "Forget_password.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/Forget_password;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "MineOnClick"
.end annotation


# instance fields
.field private dialog:Lcom/google/android/material/bottomsheet/BottomSheetDialog;

.field final synthetic this$0:Lcom/mtxny/ibms/Forget_password;


# direct methods
.method public constructor <init>(Lcom/mtxny/ibms/Forget_password;Lcom/google/android/material/bottomsheet/BottomSheetDialog;)V
    .locals 0

    .line 410
    iput-object p1, p0, Lcom/mtxny/ibms/Forget_password$MineOnClick;->this$0:Lcom/mtxny/ibms/Forget_password;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 411
    iput-object p2, p0, Lcom/mtxny/ibms/Forget_password$MineOnClick;->dialog:Lcom/google/android/material/bottomsheet/BottomSheetDialog;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 8

    .line 417
    iget-object v0, p0, Lcom/mtxny/ibms/Forget_password$MineOnClick;->this$0:Lcom/mtxny/ibms/Forget_password;

    const v1, 0x7f0900ba

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/Forget_password;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 419
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 434
    :pswitch_0
    check-cast p1, Landroid/widget/TextView;

    .line 435
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 436
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$MineOnClick;->this$0:Lcom/mtxny/ibms/Forget_password;

    const/4 v1, 0x2

    invoke-static {p1, v1}, Lcom/mtxny/ibms/Forget_password;->access$302(Lcom/mtxny/ibms/Forget_password;I)I

    goto :goto_0

    .line 428
    :pswitch_1
    check-cast p1, Landroid/widget/TextView;

    .line 429
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 430
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$MineOnClick;->this$0:Lcom/mtxny/ibms/Forget_password;

    const/4 v1, 0x0

    invoke-static {p1, v1}, Lcom/mtxny/ibms/Forget_password;->access$302(Lcom/mtxny/ibms/Forget_password;I)I

    goto :goto_0

    .line 422
    :pswitch_2
    check-cast p1, Landroid/widget/TextView;

    .line 423
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 424
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$MineOnClick;->this$0:Lcom/mtxny/ibms/Forget_password;

    const/4 v1, 0x1

    invoke-static {p1, v1}, Lcom/mtxny/ibms/Forget_password;->access$302(Lcom/mtxny/ibms/Forget_password;I)I

    .line 442
    :goto_0
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$MineOnClick;->dialog:Lcom/google/android/material/bottomsheet/BottomSheetDialog;

    invoke-virtual {p1}, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->dismiss()V

    .line 444
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$MineOnClick;->this$0:Lcom/mtxny/ibms/Forget_password;

    const v1, 0x7f09011b

    invoke-virtual {p1, v1}, Lcom/mtxny/ibms/Forget_password;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    .line 445
    iget-object v1, p0, Lcom/mtxny/ibms/Forget_password$MineOnClick;->this$0:Lcom/mtxny/ibms/Forget_password;

    const v2, 0x7f09011c

    invoke-virtual {v1, v2}, Lcom/mtxny/ibms/Forget_password;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    .line 446
    iget-object v2, p0, Lcom/mtxny/ibms/Forget_password$MineOnClick;->this$0:Lcom/mtxny/ibms/Forget_password;

    const v3, 0x7f09011d

    invoke-virtual {v2, v3}, Lcom/mtxny/ibms/Forget_password;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/EditText;

    .line 447
    iget-object v3, p0, Lcom/mtxny/ibms/Forget_password$MineOnClick;->this$0:Lcom/mtxny/ibms/Forget_password;

    const v4, 0x7f09011e

    invoke-virtual {v3, v4}, Lcom/mtxny/ibms/Forget_password;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/EditText;

    .line 448
    iget-object v4, p0, Lcom/mtxny/ibms/Forget_password$MineOnClick;->this$0:Lcom/mtxny/ibms/Forget_password;

    const v5, 0x7f09011f

    invoke-virtual {v4, v5}, Lcom/mtxny/ibms/Forget_password;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/EditText;

    .line 449
    iget-object v5, p0, Lcom/mtxny/ibms/Forget_password$MineOnClick;->this$0:Lcom/mtxny/ibms/Forget_password;

    const v6, 0x7f090120

    invoke-virtual {v5, v6}, Lcom/mtxny/ibms/Forget_password;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/EditText;

    .line 451
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 452
    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 453
    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 454
    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 455
    invoke-virtual {v4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    .line 456
    invoke-virtual {v5}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    .line 458
    iget-object v6, p0, Lcom/mtxny/ibms/Forget_password$MineOnClick;->this$0:Lcom/mtxny/ibms/Forget_password;

    const v7, 0x7f09027b

    invoke-virtual {v6, v7}, Lcom/mtxny/ibms/Forget_password;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    .line 459
    invoke-virtual {v0}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 461
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 462
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 463
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 464
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 465
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 466
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 467
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    const p1, 0x7f08015f

    .line 468
    invoke-virtual {v6, p1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    :cond_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x7f09035c
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

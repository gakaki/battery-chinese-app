.class Lcom/mtxny/ibms/Login_Activity$MineOnClick;
.super Ljava/lang/Object;
.source "Login_Activity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/Login_Activity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "MineOnClick"
.end annotation


# instance fields
.field private dialog:Lcom/google/android/material/bottomsheet/BottomSheetDialog;

.field final synthetic this$0:Lcom/mtxny/ibms/Login_Activity;


# direct methods
.method public constructor <init>(Lcom/mtxny/ibms/Login_Activity;Lcom/google/android/material/bottomsheet/BottomSheetDialog;)V
    .locals 0

    .line 478
    iput-object p1, p0, Lcom/mtxny/ibms/Login_Activity$MineOnClick;->this$0:Lcom/mtxny/ibms/Login_Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 479
    iput-object p2, p0, Lcom/mtxny/ibms/Login_Activity$MineOnClick;->dialog:Lcom/google/android/material/bottomsheet/BottomSheetDialog;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 486
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    .line 508
    :pswitch_0
    check-cast p1, Landroid/widget/TextView;

    .line 509
    iget-object v0, p0, Lcom/mtxny/ibms/Login_Activity$MineOnClick;->this$0:Lcom/mtxny/ibms/Login_Activity;

    iget-object v0, v0, Lcom/mtxny/ibms/Login_Activity;->btn_share:Landroid/widget/Button;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 510
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$MineOnClick;->this$0:Lcom/mtxny/ibms/Login_Activity;

    const/4 v0, 0x4

    invoke-static {p1, v0}, Lcom/mtxny/ibms/Login_Activity;->access$402(Lcom/mtxny/ibms/Login_Activity;I)I

    goto :goto_0

    .line 503
    :pswitch_1
    check-cast p1, Landroid/widget/TextView;

    .line 504
    iget-object v0, p0, Lcom/mtxny/ibms/Login_Activity$MineOnClick;->this$0:Lcom/mtxny/ibms/Login_Activity;

    iget-object v0, v0, Lcom/mtxny/ibms/Login_Activity;->btn_share:Landroid/widget/Button;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 505
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$MineOnClick;->this$0:Lcom/mtxny/ibms/Login_Activity;

    const/4 v0, 0x3

    invoke-static {p1, v0}, Lcom/mtxny/ibms/Login_Activity;->access$402(Lcom/mtxny/ibms/Login_Activity;I)I

    goto :goto_0

    .line 498
    :pswitch_2
    check-cast p1, Landroid/widget/TextView;

    .line 499
    iget-object v0, p0, Lcom/mtxny/ibms/Login_Activity$MineOnClick;->this$0:Lcom/mtxny/ibms/Login_Activity;

    iget-object v0, v0, Lcom/mtxny/ibms/Login_Activity;->btn_share:Landroid/widget/Button;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 500
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$MineOnClick;->this$0:Lcom/mtxny/ibms/Login_Activity;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/mtxny/ibms/Login_Activity;->access$402(Lcom/mtxny/ibms/Login_Activity;I)I

    goto :goto_0

    .line 493
    :pswitch_3
    check-cast p1, Landroid/widget/TextView;

    .line 494
    iget-object v0, p0, Lcom/mtxny/ibms/Login_Activity$MineOnClick;->this$0:Lcom/mtxny/ibms/Login_Activity;

    iget-object v0, v0, Lcom/mtxny/ibms/Login_Activity;->btn_share:Landroid/widget/Button;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 495
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$MineOnClick;->this$0:Lcom/mtxny/ibms/Login_Activity;

    const/4 v0, 0x2

    invoke-static {p1, v0}, Lcom/mtxny/ibms/Login_Activity;->access$402(Lcom/mtxny/ibms/Login_Activity;I)I

    goto :goto_0

    .line 488
    :pswitch_4
    check-cast p1, Landroid/widget/TextView;

    .line 489
    iget-object v0, p0, Lcom/mtxny/ibms/Login_Activity$MineOnClick;->this$0:Lcom/mtxny/ibms/Login_Activity;

    iget-object v0, v0, Lcom/mtxny/ibms/Login_Activity;->btn_share:Landroid/widget/Button;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 490
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$MineOnClick;->this$0:Lcom/mtxny/ibms/Login_Activity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/mtxny/ibms/Login_Activity;->access$402(Lcom/mtxny/ibms/Login_Activity;I)I

    .line 516
    :goto_0
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$MineOnClick;->dialog:Lcom/google/android/material/bottomsheet/BottomSheetDialog;

    invoke-virtual {p1}, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->dismiss()V

    .line 518
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$MineOnClick;->this$0:Lcom/mtxny/ibms/Login_Activity;

    const v0, 0x7f090048

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/Login_Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    .line 519
    iget-object v0, p0, Lcom/mtxny/ibms/Login_Activity$MineOnClick;->this$0:Lcom/mtxny/ibms/Login_Activity;

    const v1, 0x7f0901fe

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/Login_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    .line 520
    iget-object v1, p0, Lcom/mtxny/ibms/Login_Activity$MineOnClick;->this$0:Lcom/mtxny/ibms/Login_Activity;

    const v2, 0x7f0901c2

    invoke-virtual {v1, v2}, Lcom/mtxny/ibms/Login_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 521
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 522
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 523
    iget-object v2, p0, Lcom/mtxny/ibms/Login_Activity$MineOnClick;->this$0:Lcom/mtxny/ibms/Login_Activity;

    iget-object v2, v2, Lcom/mtxny/ibms/Login_Activity;->btn_share:Landroid/widget/Button;

    invoke-virtual {v2}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    .line 524
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    const p1, 0x7f08015f

    .line 525
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    :cond_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x7f09035b
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.class Lcom/mtxny/ibms/Forget_password$10;
.super Ljava/lang/Object;
.source "Forget_password.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/Forget_password;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/Forget_password;

.field final synthetic val$forget_editText5:Landroid/widget/EditText;

.field final synthetic val$forget_editText6:Landroid/widget/EditText;

.field final synthetic val$mMainTv:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/Forget_password;Landroid/widget/TextView;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 0

    .line 250
    iput-object p1, p0, Lcom/mtxny/ibms/Forget_password$10;->this$0:Lcom/mtxny/ibms/Forget_password;

    iput-object p2, p0, Lcom/mtxny/ibms/Forget_password$10;->val$mMainTv:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/mtxny/ibms/Forget_password$10;->val$forget_editText5:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/mtxny/ibms/Forget_password$10;->val$forget_editText6:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 254
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$10;->val$mMainTv:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p1

    iget-object v0, p0, Lcom/mtxny/ibms/Forget_password$10;->this$0:Lcom/mtxny/ibms/Forget_password;

    .line 255
    invoke-virtual {v0}, Lcom/mtxny/ibms/Forget_password;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f08015f

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v0

    .line 254
    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x1

    xor-int/2addr p1, v0

    if-ne p1, v0, :cond_0

    return-void

    .line 265
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$10;->this$0:Lcom/mtxny/ibms/Forget_password;

    iget-object p1, p1, Lcom/mtxny/ibms/Forget_password;->accountET:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 266
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$10;->this$0:Lcom/mtxny/ibms/Forget_password;

    const v0, 0x7f0f0074

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/Forget_password;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    return-void

    .line 271
    :cond_1
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$10;->this$0:Lcom/mtxny/ibms/Forget_password;

    iget-object p1, p1, Lcom/mtxny/ibms/Forget_password;->phoneET:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 272
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$10;->this$0:Lcom/mtxny/ibms/Forget_password;

    const v0, 0x7f0f0078

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/Forget_password;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    return-void

    .line 277
    :cond_2
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$10;->this$0:Lcom/mtxny/ibms/Forget_password;

    iget-object p1, p1, Lcom/mtxny/ibms/Forget_password;->phoneET:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/CommonUtils;->isMobile(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 278
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$10;->this$0:Lcom/mtxny/ibms/Forget_password;

    const v0, 0x7f0f007c

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/Forget_password;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    return-void

    .line 283
    :cond_3
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$10;->this$0:Lcom/mtxny/ibms/Forget_password;

    iget-object p1, p1, Lcom/mtxny/ibms/Forget_password;->imgCodeET:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 284
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$10;->this$0:Lcom/mtxny/ibms/Forget_password;

    const v0, 0x7f0f0076

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/Forget_password;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    return-void

    .line 289
    :cond_4
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$10;->this$0:Lcom/mtxny/ibms/Forget_password;

    iget-object p1, p1, Lcom/mtxny/ibms/Forget_password;->smsCodeET:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 290
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$10;->this$0:Lcom/mtxny/ibms/Forget_password;

    const v0, 0x7f0f0079

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/Forget_password;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    return-void

    .line 295
    :cond_5
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$10;->this$0:Lcom/mtxny/ibms/Forget_password;

    iget-object p1, p1, Lcom/mtxny/ibms/Forget_password;->password1:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_b

    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$10;->this$0:Lcom/mtxny/ibms/Forget_password;

    iget-object p1, p1, Lcom/mtxny/ibms/Forget_password;->password2:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_6

    goto/16 :goto_2

    .line 301
    :cond_6
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$10;->this$0:Lcom/mtxny/ibms/Forget_password;

    iget-object p1, p1, Lcom/mtxny/ibms/Forget_password;->password1:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v2, 0x6

    if-lt p1, v2, :cond_a

    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$10;->this$0:Lcom/mtxny/ibms/Forget_password;

    iget-object p1, p1, Lcom/mtxny/ibms/Forget_password;->password2:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-ge p1, v2, :cond_7

    goto :goto_1

    .line 306
    :cond_7
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$10;->val$mMainTv:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p1

    iget-object v2, p0, Lcom/mtxny/ibms/Forget_password$10;->this$0:Lcom/mtxny/ibms/Forget_password;

    .line 307
    invoke-virtual {v2}, Lcom/mtxny/ibms/Forget_password;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v1

    .line 306
    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-ne p1, v0, :cond_9

    .line 310
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$10;->val$forget_editText5:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/mtxny/ibms/Forget_password$10;->val$forget_editText6:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 311
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$10;->this$0:Lcom/mtxny/ibms/Forget_password;

    invoke-static {p1}, Lcom/mtxny/ibms/Forget_password;->access$100(Lcom/mtxny/ibms/Forget_password;)V

    goto :goto_0

    .line 313
    :cond_8
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$10;->this$0:Lcom/mtxny/ibms/Forget_password;

    const v0, 0x7f0f0077

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/Forget_password;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    :cond_9
    :goto_0
    return-void

    .line 302
    :cond_a
    :goto_1
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$10;->this$0:Lcom/mtxny/ibms/Forget_password;

    const v0, 0x7f0f0264

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/Forget_password;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    return-void

    .line 296
    :cond_b
    :goto_2
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$10;->this$0:Lcom/mtxny/ibms/Forget_password;

    const v0, 0x7f0f0265

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/Forget_password;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    return-void
.end method

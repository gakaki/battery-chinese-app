.class Lcom/mtxny/ibms/PasswordChange$10;
.super Ljava/lang/Object;
.source "PasswordChange.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/PasswordChange;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/PasswordChange;

.field final synthetic val$mMainTv:Landroid/widget/TextView;

.field final synthetic val$passwordEt2:Landroid/widget/EditText;

.field final synthetic val$passwordEt3:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/PasswordChange;Landroid/widget/TextView;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 0

    .line 183
    iput-object p1, p0, Lcom/mtxny/ibms/PasswordChange$10;->this$0:Lcom/mtxny/ibms/PasswordChange;

    iput-object p2, p0, Lcom/mtxny/ibms/PasswordChange$10;->val$mMainTv:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/mtxny/ibms/PasswordChange$10;->val$passwordEt2:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/mtxny/ibms/PasswordChange$10;->val$passwordEt3:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 186
    iget-object p1, p0, Lcom/mtxny/ibms/PasswordChange$10;->val$mMainTv:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p1

    iget-object v0, p0, Lcom/mtxny/ibms/PasswordChange$10;->this$0:Lcom/mtxny/ibms/PasswordChange;

    invoke-virtual {v0}, Lcom/mtxny/ibms/PasswordChange;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f08015f

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x1

    xor-int/2addr p1, v0

    if-ne p1, v0, :cond_0

    return-void

    .line 191
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/PasswordChange$10;->this$0:Lcom/mtxny/ibms/PasswordChange;

    iget-object p1, p1, Lcom/mtxny/ibms/PasswordChange;->etOldPwd:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_7

    iget-object p1, p0, Lcom/mtxny/ibms/PasswordChange$10;->this$0:Lcom/mtxny/ibms/PasswordChange;

    iget-object p1, p1, Lcom/mtxny/ibms/PasswordChange;->etNewPwd1:Landroid/widget/EditText;

    .line 192
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_7

    iget-object p1, p0, Lcom/mtxny/ibms/PasswordChange$10;->this$0:Lcom/mtxny/ibms/PasswordChange;

    iget-object p1, p1, Lcom/mtxny/ibms/PasswordChange;->etNewPwd2:Landroid/widget/EditText;

    .line 193
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto/16 :goto_2

    .line 199
    :cond_1
    iget-object p1, p0, Lcom/mtxny/ibms/PasswordChange$10;->this$0:Lcom/mtxny/ibms/PasswordChange;

    iget-object p1, p1, Lcom/mtxny/ibms/PasswordChange;->etOldPwd:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v2, 0x6

    if-lt p1, v2, :cond_6

    iget-object p1, p0, Lcom/mtxny/ibms/PasswordChange$10;->this$0:Lcom/mtxny/ibms/PasswordChange;

    iget-object p1, p1, Lcom/mtxny/ibms/PasswordChange;->etNewPwd1:Landroid/widget/EditText;

    .line 200
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lt p1, v2, :cond_6

    iget-object p1, p0, Lcom/mtxny/ibms/PasswordChange$10;->this$0:Lcom/mtxny/ibms/PasswordChange;

    iget-object p1, p1, Lcom/mtxny/ibms/PasswordChange;->etNewPwd2:Landroid/widget/EditText;

    .line 201
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-ge p1, v2, :cond_2

    goto :goto_1

    .line 206
    :cond_2
    iget-object p1, p0, Lcom/mtxny/ibms/PasswordChange$10;->val$mMainTv:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p1

    iget-object v2, p0, Lcom/mtxny/ibms/PasswordChange$10;->this$0:Lcom/mtxny/ibms/PasswordChange;

    invoke-virtual {v2}, Lcom/mtxny/ibms/PasswordChange;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-ne p1, v0, :cond_5

    .line 207
    iget-object p1, p0, Lcom/mtxny/ibms/PasswordChange$10;->val$passwordEt2:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/mtxny/ibms/PasswordChange$10;->val$passwordEt3:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 208
    iget-object p1, p0, Lcom/mtxny/ibms/PasswordChange$10;->this$0:Lcom/mtxny/ibms/PasswordChange;

    iget-object p1, p1, Lcom/mtxny/ibms/PasswordChange;->etOldPwd:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/mtxny/ibms/PasswordChange$10;->this$0:Lcom/mtxny/ibms/PasswordChange;

    iget-object v0, v0, Lcom/mtxny/ibms/PasswordChange;->etNewPwd1:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 209
    iget-object p1, p0, Lcom/mtxny/ibms/PasswordChange$10;->this$0:Lcom/mtxny/ibms/PasswordChange;

    const v0, 0x7f0f0300

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/PasswordChange;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    return-void

    .line 212
    :cond_3
    iget-object p1, p0, Lcom/mtxny/ibms/PasswordChange$10;->this$0:Lcom/mtxny/ibms/PasswordChange;

    invoke-static {p1}, Lcom/mtxny/ibms/PasswordChange;->access$000(Lcom/mtxny/ibms/PasswordChange;)V

    goto :goto_0

    .line 215
    :cond_4
    iget-object p1, p0, Lcom/mtxny/ibms/PasswordChange$10;->this$0:Lcom/mtxny/ibms/PasswordChange;

    const v0, 0x7f0f0259

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/PasswordChange;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    :cond_5
    :goto_0
    return-void

    .line 202
    :cond_6
    :goto_1
    iget-object p1, p0, Lcom/mtxny/ibms/PasswordChange$10;->this$0:Lcom/mtxny/ibms/PasswordChange;

    const v0, 0x7f0f0264

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/PasswordChange;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    return-void

    .line 194
    :cond_7
    :goto_2
    iget-object p1, p0, Lcom/mtxny/ibms/PasswordChange$10;->this$0:Lcom/mtxny/ibms/PasswordChange;

    const v0, 0x7f0f0265

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/PasswordChange;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    return-void
.end method

.class Lcom/mtxny/ibms/Login_Activity$8;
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

.field final synthetic val$imageView:Landroid/widget/ImageView;

.field final synthetic val$passwordEt:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/Login_Activity;Landroid/widget/EditText;Landroid/widget/ImageView;)V
    .locals 0

    .line 262
    iput-object p1, p0, Lcom/mtxny/ibms/Login_Activity$8;->this$0:Lcom/mtxny/ibms/Login_Activity;

    iput-object p2, p0, Lcom/mtxny/ibms/Login_Activity$8;->val$passwordEt:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/mtxny/ibms/Login_Activity$8;->val$imageView:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 265
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$8;->val$passwordEt:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getTransformationMethod()Landroid/text/method/TransformationMethod;

    move-result-object p1

    .line 266
    invoke-static {}, Landroid/text/method/HideReturnsTransformationMethod;->getInstance()Landroid/text/method/HideReturnsTransformationMethod;

    move-result-object v0

    if-ne p1, v0, :cond_0

    .line 267
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$8;->val$passwordEt:Landroid/widget/EditText;

    invoke-static {}, Landroid/text/method/PasswordTransformationMethod;->getInstance()Landroid/text/method/PasswordTransformationMethod;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    .line 268
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$8;->val$imageView:Landroid/widget/ImageView;

    const v0, 0x7f080138

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 270
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$8;->val$passwordEt:Landroid/widget/EditText;

    invoke-static {}, Landroid/text/method/HideReturnsTransformationMethod;->getInstance()Landroid/text/method/HideReturnsTransformationMethod;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    .line 271
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$8;->val$imageView:Landroid/widget/ImageView;

    const v0, 0x7f080128

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 274
    :goto_0
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$8;->val$passwordEt:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 276
    invoke-interface {p1}, Landroid/text/Spannable;->length()I

    move-result v0

    invoke-static {p1, v0}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    :cond_1
    return-void
.end method

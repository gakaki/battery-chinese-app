.class Lcom/mtxny/ibms/BMSBottomFragment3$1;
.super Ljava/lang/Object;
.source "BMSBottomFragment3.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/BMSBottomFragment3;->onActivityCreated(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/BMSBottomFragment3;

.field final synthetic val$bms_control1:Landroid/widget/TextView;

.field final synthetic val$text_13_2:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/BMSBottomFragment3;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lcom/mtxny/ibms/BMSBottomFragment3$1;->this$0:Lcom/mtxny/ibms/BMSBottomFragment3;

    iput-object p2, p0, Lcom/mtxny/ibms/BMSBottomFragment3$1;->val$bms_control1:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/mtxny/ibms/BMSBottomFragment3$1;->val$text_13_2:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 42
    iget-object p1, p0, Lcom/mtxny/ibms/BMSBottomFragment3$1;->val$bms_control1:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p1

    iget-object v0, p0, Lcom/mtxny/ibms/BMSBottomFragment3$1;->this$0:Lcom/mtxny/ibms/BMSBottomFragment3;

    invoke-virtual {v0}, Lcom/mtxny/ibms/BMSBottomFragment3;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0800f6

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 44
    iget-object p1, p0, Lcom/mtxny/ibms/BMSBottomFragment3$1;->val$bms_control1:Landroid/widget/TextView;

    const v0, 0x7f0800f8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 45
    iget-object p1, p0, Lcom/mtxny/ibms/BMSBottomFragment3$1;->val$text_13_2:Landroid/widget/TextView;

    const-string v0, "\u5f00\u542f"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 50
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/BMSBottomFragment3$1;->val$bms_control1:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 51
    iget-object p1, p0, Lcom/mtxny/ibms/BMSBottomFragment3$1;->val$text_13_2:Landroid/widget/TextView;

    const-string v0, "\u5173\u95ed"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

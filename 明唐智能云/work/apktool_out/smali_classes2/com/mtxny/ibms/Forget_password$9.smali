.class Lcom/mtxny/ibms/Forget_password$9;
.super Ljava/lang/Object;
.source "Forget_password.java"

# interfaces
.implements Lcom/mtxny/ibms/Forget_password$EditTextChangeListener;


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

.field final synthetic val$mMainTv:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/Forget_password;Landroid/widget/TextView;)V
    .locals 0

    .line 234
    iput-object p1, p0, Lcom/mtxny/ibms/Forget_password$9;->this$0:Lcom/mtxny/ibms/Forget_password;

    iput-object p2, p0, Lcom/mtxny/ibms/Forget_password$9;->val$mMainTv:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public allHasContent(Z)V
    .locals 3

    .line 237
    iget-object v0, p0, Lcom/mtxny/ibms/Forget_password$9;->this$0:Lcom/mtxny/ibms/Forget_password;

    const v1, 0x7f09027b

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/Forget_password;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 238
    iget-object v1, p0, Lcom/mtxny/ibms/Forget_password$9;->this$0:Lcom/mtxny/ibms/Forget_password;

    const v2, 0x7f0900ba

    invoke-virtual {v1, v2}, Lcom/mtxny/ibms/Forget_password;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/Button;

    .line 239
    invoke-virtual {v1}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    if-eqz p1, :cond_0

    const p1, 0x7f08015f

    .line 242
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    goto :goto_0

    .line 244
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$9;->val$mMainTv:Landroid/widget/TextView;

    const v0, 0x7f08015e

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    :goto_0
    return-void
.end method

.class Lcom/mtxny/ibms/PasswordChange$9;
.super Ljava/lang/Object;
.source "PasswordChange.java"

# interfaces
.implements Lcom/mtxny/ibms/Forget_password$EditTextChangeListener;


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


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/PasswordChange;)V
    .locals 0

    .line 171
    iput-object p1, p0, Lcom/mtxny/ibms/PasswordChange$9;->this$0:Lcom/mtxny/ibms/PasswordChange;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public allHasContent(Z)V
    .locals 2

    .line 174
    iget-object v0, p0, Lcom/mtxny/ibms/PasswordChange$9;->this$0:Lcom/mtxny/ibms/PasswordChange;

    const v1, 0x7f0901fd

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/PasswordChange;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz p1, :cond_0

    const p1, 0x7f08015f

    .line 176
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    goto :goto_0

    :cond_0
    const p1, 0x7f08015e

    .line 178
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    :goto_0
    return-void
.end method

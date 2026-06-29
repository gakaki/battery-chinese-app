.class Lcom/mtxny/ibms/PasswordChange$7;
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


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/PasswordChange;)V
    .locals 0

    .line 141
    iput-object p1, p0, Lcom/mtxny/ibms/PasswordChange$7;->this$0:Lcom/mtxny/ibms/PasswordChange;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 144
    iget-object p1, p0, Lcom/mtxny/ibms/PasswordChange$7;->this$0:Lcom/mtxny/ibms/PasswordChange;

    const v0, 0x7f0901fb

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/PasswordChange;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    const-string v0, ""

    .line 145
    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.class Lcom/mtxny/ibms/Login_Activity$6;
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


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/Login_Activity;)V
    .locals 0

    .line 228
    iput-object p1, p0, Lcom/mtxny/ibms/Login_Activity$6;->this$0:Lcom/mtxny/ibms/Login_Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 231
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$6;->this$0:Lcom/mtxny/ibms/Login_Activity;

    const v0, 0x7f090048

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/Login_Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    const-string v0, ""

    .line 232
    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 233
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$6;->this$0:Lcom/mtxny/ibms/Login_Activity;

    iget-object p1, p1, Lcom/mtxny/ibms/Login_Activity;->password_et:Landroid/widget/EditText;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

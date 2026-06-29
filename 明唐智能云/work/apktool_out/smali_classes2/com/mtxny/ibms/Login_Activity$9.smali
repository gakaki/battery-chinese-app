.class Lcom/mtxny/ibms/Login_Activity$9;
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

.field final synthetic val$passwordEt:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/Login_Activity;Landroid/widget/EditText;)V
    .locals 0

    .line 282
    iput-object p1, p0, Lcom/mtxny/ibms/Login_Activity$9;->this$0:Lcom/mtxny/ibms/Login_Activity;

    iput-object p2, p0, Lcom/mtxny/ibms/Login_Activity$9;->val$passwordEt:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 285
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$9;->val$passwordEt:Landroid/widget/EditText;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

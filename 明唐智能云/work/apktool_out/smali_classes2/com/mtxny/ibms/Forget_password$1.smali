.class Lcom/mtxny/ibms/Forget_password$1;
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


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/Forget_password;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lcom/mtxny/ibms/Forget_password$1;->this$0:Lcom/mtxny/ibms/Forget_password;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 87
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/mtxny/ibms/Forget_password$1;->this$0:Lcom/mtxny/ibms/Forget_password;

    const-class v1, Lcom/mtxny/ibms/Login_Activity;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 88
    iget-object v0, p0, Lcom/mtxny/ibms/Forget_password$1;->this$0:Lcom/mtxny/ibms/Forget_password;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/Forget_password;->startActivity(Landroid/content/Intent;)V

    .line 89
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$1;->this$0:Lcom/mtxny/ibms/Forget_password;

    invoke-virtual {p1}, Lcom/mtxny/ibms/Forget_password;->finish()V

    return-void
.end method

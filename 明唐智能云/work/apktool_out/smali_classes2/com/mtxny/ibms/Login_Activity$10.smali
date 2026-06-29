.class Lcom/mtxny/ibms/Login_Activity$10;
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

    .line 290
    iput-object p1, p0, Lcom/mtxny/ibms/Login_Activity$10;->this$0:Lcom/mtxny/ibms/Login_Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 294
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/mtxny/ibms/Login_Activity$10;->this$0:Lcom/mtxny/ibms/Login_Activity;

    const-class v1, Lcom/mtxny/ibms/Forget_password;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 295
    iget-object v0, p0, Lcom/mtxny/ibms/Login_Activity$10;->this$0:Lcom/mtxny/ibms/Login_Activity;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/Login_Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

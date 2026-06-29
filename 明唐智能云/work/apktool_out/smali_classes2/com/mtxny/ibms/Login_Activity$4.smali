.class Lcom/mtxny/ibms/Login_Activity$4;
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

    .line 206
    iput-object p1, p0, Lcom/mtxny/ibms/Login_Activity$4;->this$0:Lcom/mtxny/ibms/Login_Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 209
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/mtxny/ibms/Login_Activity$4;->this$0:Lcom/mtxny/ibms/Login_Activity;

    const-class v1, Lcom/mtxny/ibms/Web;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 210
    iget-object v0, p0, Lcom/mtxny/ibms/Login_Activity$4;->this$0:Lcom/mtxny/ibms/Login_Activity;

    const v1, 0x7f0f0332

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/Login_Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "title"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "url"

    const-string v1, "https://app.mtbms.com:883/front/battery_h5_android/dist/index.html#/userAgreement?"

    .line 211
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 212
    iget-object v0, p0, Lcom/mtxny/ibms/Login_Activity$4;->this$0:Lcom/mtxny/ibms/Login_Activity;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/Login_Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

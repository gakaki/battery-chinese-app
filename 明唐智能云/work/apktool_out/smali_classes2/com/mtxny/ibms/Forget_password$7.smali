.class Lcom/mtxny/ibms/Forget_password$7;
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
.field private SWITCH:Z

.field final synthetic this$0:Lcom/mtxny/ibms/Forget_password;

.field final synthetic val$imageView10:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/Forget_password;Landroid/widget/ImageView;)V
    .locals 0

    .line 172
    iput-object p1, p0, Lcom/mtxny/ibms/Forget_password$7;->this$0:Lcom/mtxny/ibms/Forget_password;

    iput-object p2, p0, Lcom/mtxny/ibms/Forget_password$7;->val$imageView10:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 174
    iput-boolean p1, p0, Lcom/mtxny/ibms/Forget_password$7;->SWITCH:Z

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 179
    iget-boolean p1, p0, Lcom/mtxny/ibms/Forget_password$7;->SWITCH:Z

    if-nez p1, :cond_0

    .line 180
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$7;->val$imageView10:Landroid/widget/ImageView;

    const v0, 0x7f080138

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 p1, 0x1

    .line 182
    iput-boolean p1, p0, Lcom/mtxny/ibms/Forget_password$7;->SWITCH:Z

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    .line 184
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$7;->val$imageView10:Landroid/widget/ImageView;

    const v0, 0x7f080128

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 p1, 0x0

    .line 186
    iput-boolean p1, p0, Lcom/mtxny/ibms/Forget_password$7;->SWITCH:Z

    :cond_1
    :goto_0
    return-void
.end method

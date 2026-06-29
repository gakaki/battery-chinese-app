.class Lcom/mtxny/ibms/Forget_password$15;
.super Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackBitmap;
.source "Forget_password.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/Forget_password;->getImgCode()V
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

    .line 580
    iput-object p1, p0, Lcom/mtxny/ibms/Forget_password$15;->this$0:Lcom/mtxny/ibms/Forget_password;

    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackBitmap;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lokhttp3/Call;Ljava/lang/Exception;)V
    .locals 0

    .line 583
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$15;->this$0:Lcom/mtxny/ibms/Forget_password;

    const p2, 0x7f0f0243

    invoke-static {p1, p2}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;I)V

    return-void
.end method

.method public onResponse(Landroid/graphics/Bitmap;)V
    .locals 2

    if-nez p1, :cond_0

    goto :goto_0

    .line 593
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/Forget_password$15;->this$0:Lcom/mtxny/ibms/Forget_password;

    iget-object v0, v0, Lcom/mtxny/ibms/Forget_password;->ivShowCode:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 594
    iget-object v0, p0, Lcom/mtxny/ibms/Forget_password$15;->this$0:Lcom/mtxny/ibms/Forget_password;

    iget-object v0, v0, Lcom/mtxny/ibms/Forget_password;->tvImgCode:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 595
    iget-object v0, p0, Lcom/mtxny/ibms/Forget_password$15;->this$0:Lcom/mtxny/ibms/Forget_password;

    iget-object v0, v0, Lcom/mtxny/ibms/Forget_password;->imgCodeET:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 596
    iget-object v0, p0, Lcom/mtxny/ibms/Forget_password$15;->this$0:Lcom/mtxny/ibms/Forget_password;

    iget-object v0, v0, Lcom/mtxny/ibms/Forget_password;->ivShowCode:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :goto_0
    return-void
.end method

.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 580
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Forget_password$15;->onResponse(Landroid/graphics/Bitmap;)V

    return-void
.end method

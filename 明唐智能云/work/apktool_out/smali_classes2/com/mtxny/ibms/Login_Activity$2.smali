.class Lcom/mtxny/ibms/Login_Activity$2;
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

.field final synthetic val$imageView1:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/Login_Activity;Landroid/widget/ImageView;)V
    .locals 0

    .line 173
    iput-object p1, p0, Lcom/mtxny/ibms/Login_Activity$2;->this$0:Lcom/mtxny/ibms/Login_Activity;

    iput-object p2, p0, Lcom/mtxny/ibms/Login_Activity$2;->val$imageView1:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 177
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->isZH_CN()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 178
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$2;->val$imageView1:Landroid/widget/ImageView;

    const v1, 0x7f0800c2

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    const-string p1, "en_US"

    .line 179
    invoke-static {p1}, Lcom/mtxny/ibms/util/CommonUtils;->saveLanguage(Ljava/lang/String;)V

    .line 180
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$2;->this$0:Lcom/mtxny/ibms/Login_Activity;

    invoke-static {p1}, Lcom/mtxny/ibms/util/CommonUtils;->switchLanguage(Landroid/content/Context;)V

    .line 181
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$2;->this$0:Lcom/mtxny/ibms/Login_Activity;

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/Login_Activity;->onCreate(Landroid/os/Bundle;)V

    goto :goto_0

    .line 183
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$2;->val$imageView1:Landroid/widget/ImageView;

    const v1, 0x7f0800c1

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    const-string p1, "zh_CN"

    .line 184
    invoke-static {p1}, Lcom/mtxny/ibms/util/CommonUtils;->saveLanguage(Ljava/lang/String;)V

    .line 185
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$2;->this$0:Lcom/mtxny/ibms/Login_Activity;

    invoke-static {p1}, Lcom/mtxny/ibms/util/CommonUtils;->switchLanguage(Landroid/content/Context;)V

    .line 186
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$2;->this$0:Lcom/mtxny/ibms/Login_Activity;

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/Login_Activity;->onCreate(Landroid/os/Bundle;)V

    :goto_0
    return-void
.end method

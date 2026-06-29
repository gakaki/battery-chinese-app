.class Lio/dcloud/feature/igetui/UniVerifyActivity$4;
.super Ljava/lang/Object;
.source "UniVerifyActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/igetui/UniVerifyActivity;->startLogin()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/igetui/UniVerifyActivity;


# direct methods
.method constructor <init>(Lio/dcloud/feature/igetui/UniVerifyActivity;)V
    .locals 0

    .line 625
    iput-object p1, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$4;->this$0:Lio/dcloud/feature/igetui/UniVerifyActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 628
    iget-object p1, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$4;->this$0:Lio/dcloud/feature/igetui/UniVerifyActivity;

    invoke-static {p1}, Lio/dcloud/feature/igetui/UniVerifyActivity;->access$200(Lio/dcloud/feature/igetui/UniVerifyActivity;)Landroidx/appcompat/widget/AppCompatCheckBox;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/appcompat/widget/AppCompatCheckBox;->isChecked()Z

    move-result p1

    if-nez p1, :cond_1

    .line 629
    iget-object p1, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$4;->this$0:Lio/dcloud/feature/igetui/UniVerifyActivity;

    invoke-static {}, Lio/dcloud/application/DCLoudApplicationImpl;->self()Lio/dcloud/application/DCLoudApplicationImpl;

    move-result-object v0

    invoke-virtual {v0}, Lio/dcloud/application/DCLoudApplicationImpl;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lio/dcloud/feature/oauth/univerify/R$string;->dcloud_feature_oauth_univerify_un_checked_toast_text:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lcom/dcloud/android/widget/toast/ToastCompat;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Lcom/dcloud/android/widget/toast/ToastCompat;

    move-result-object p1

    .line 630
    iget-object v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$4;->this$0:Lio/dcloud/feature/igetui/UniVerifyActivity;

    invoke-static {v0}, Lio/dcloud/feature/igetui/UniVerifyActivity;->access$300(Lio/dcloud/feature/igetui/UniVerifyActivity;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x11

    invoke-virtual {p1, v0, v1, v1}, Lcom/dcloud/android/widget/toast/ToastCompat;->setGravity(III)V

    .line 631
    :cond_0
    invoke-virtual {p1}, Lcom/dcloud/android/widget/toast/ToastCompat;->show()V

    .line 633
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "please confirm scheme"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 635
    :cond_1
    iget-object p1, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$4;->this$0:Lio/dcloud/feature/igetui/UniVerifyActivity;

    invoke-static {p1}, Lio/dcloud/feature/igetui/UniVerifyActivity;->access$400(Lio/dcloud/feature/igetui/UniVerifyActivity;)V

    return-void
.end method

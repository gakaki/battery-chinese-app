.class Lcom/g/gysdk/view/ELoginActivity$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/view/ELoginActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/g/gysdk/view/ELoginActivity;


# direct methods
.method constructor <init>(Lcom/g/gysdk/view/ELoginActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/view/ELoginActivity$2;->a:Lcom/g/gysdk/view/ELoginActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    :try_start_0
    invoke-static {}, Lcom/g/gysdk/cta/b;->a()Lcom/g/gysdk/cta/b;

    move-result-object p1

    invoke-virtual {p1}, Lcom/g/gysdk/cta/b;->onLoginButtonClick()V

    iget-object p1, p0, Lcom/g/gysdk/view/ELoginActivity$2;->a:Lcom/g/gysdk/view/ELoginActivity;

    invoke-static {p1}, Lcom/g/gysdk/view/ELoginActivity;->b(Lcom/g/gysdk/view/ELoginActivity;)Landroid/widget/CheckBox;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/g/gysdk/view/ELoginActivity$2;->a:Lcom/g/gysdk/view/ELoginActivity;

    invoke-static {p1}, Lcom/g/gysdk/view/ELoginActivity;->c(Lcom/g/gysdk/view/ELoginActivity;)Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->isShowPrivacyUncheckedToast()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/g/gysdk/view/ELoginActivity$2;->a:Lcom/g/gysdk/view/ELoginActivity;

    invoke-virtual {p1}, Lcom/g/gysdk/view/ELoginActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity$2;->a:Lcom/g/gysdk/view/ELoginActivity;

    invoke-static {v0}, Lcom/g/gysdk/view/ELoginActivity;->c(Lcom/g/gysdk/view/ELoginActivity;)Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getPrivacyUnCheckedToastText()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_0
    return-void

    :cond_1
    iget-object p1, p0, Lcom/g/gysdk/view/ELoginActivity$2;->a:Lcom/g/gysdk/view/ELoginActivity;

    invoke-static {p1}, Lcom/g/gysdk/view/ELoginActivity;->d(Lcom/g/gysdk/view/ELoginActivity;)V

    iget-object p1, p0, Lcom/g/gysdk/view/ELoginActivity$2;->a:Lcom/g/gysdk/view/ELoginActivity;

    invoke-static {p1}, Lcom/g/gysdk/view/ELoginActivity;->e(Lcom/g/gysdk/view/ELoginActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/g/gysdk/view/ELoginActivity;->a(Lcom/g/gysdk/view/ELoginActivity;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    return-void
.end method

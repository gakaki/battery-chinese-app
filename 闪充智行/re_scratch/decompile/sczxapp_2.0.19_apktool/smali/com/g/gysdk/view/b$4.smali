.class Lcom/g/gysdk/view/b$4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/view/b;->f()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/g/gysdk/view/b;


# direct methods
.method constructor <init>(Lcom/g/gysdk/view/b;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/view/b$4;->a:Lcom/g/gysdk/view/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 8

    iget-object v0, p0, Lcom/g/gysdk/view/b$4;->a:Lcom/g/gysdk/view/b;

    invoke-static {v0}, Lcom/g/gysdk/view/b;->a(Lcom/g/gysdk/view/b;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "GyEloginUIHelper is already destroyed"

    invoke-static {p1}, Lcom/g/gysdk/a/ap;->a(Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/g/gysdk/view/b$4;->a:Lcom/g/gysdk/view/b;

    invoke-static {v2}, Lcom/g/gysdk/view/b;->b(Lcom/g/gysdk/view/b;)Lcom/g/gysdk/a;

    move-result-object v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/g/gysdk/view/b$4;->a:Lcom/g/gysdk/view/b;

    invoke-static {v2}, Lcom/g/gysdk/view/b;->b(Lcom/g/gysdk/view/b;)Lcom/g/gysdk/a;

    move-result-object v2

    invoke-virtual {v2}, Lcom/g/gysdk/a;->a()V

    :cond_1
    iget-object v2, p0, Lcom/g/gysdk/view/b$4;->a:Lcom/g/gysdk/view/b;

    invoke-static {v2}, Lcom/g/gysdk/view/b;->c(Lcom/g/gysdk/view/b;)Lcom/g/gysdk/EloginActivityParam;

    move-result-object v2

    invoke-virtual {v2}, Lcom/g/gysdk/EloginActivityParam;->getPrivacyCheckbox()Landroid/widget/CheckBox;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v2

    iget-object v3, p0, Lcom/g/gysdk/view/b$4;->a:Lcom/g/gysdk/view/b;

    invoke-static {v3}, Lcom/g/gysdk/view/b;->d(Lcom/g/gysdk/view/b;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/g/gysdk/view/b$4;->a:Lcom/g/gysdk/view/b;

    invoke-static {v4, p1}, Lcom/g/gysdk/view/b;->a(Lcom/g/gysdk/view/b;Landroid/view/View;)Z

    move-result p1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "login, loginBt onClick isChecked:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, ", loginState:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v3, :cond_2

    move-object v5, v3

    goto :goto_0

    :cond_2
    const-string v5, "\u6b63\u5e38"

    :goto_0
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " loginOnClickListener:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/g/gysdk/a/ao;->a(Ljava/lang/String;)V

    sget-object v4, Lcom/g/gysdk/GyErrorCode;->SUCCESS:Lcom/g/gysdk/GyErrorCode;

    iget-object v5, p0, Lcom/g/gysdk/view/b$4;->a:Lcom/g/gysdk/view/b;

    invoke-static {v5}, Lcom/g/gysdk/view/b;->e(Lcom/g/gysdk/view/b;)Ljava/lang/String;

    move-result-object v5

    invoke-static {}, Lcom/g/gysdk/a/d;->a()Ljava/lang/String;

    move-result-object v6

    const-string v7, "clickOnLogin"

    invoke-static {v7, v4, v5, v6}, Lcom/g/gysdk/a/b;->a(Ljava/lang/String;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;Ljava/lang/String;)V

    const-string v4, "eLogin"

    if-nez v2, :cond_3

    iget-object p1, p0, Lcom/g/gysdk/view/b$4;->a:Lcom/g/gysdk/view/b;

    const-string v0, "\u9690\u79c1\u534f\u8bae\u672a\u6253\u52fe"

    invoke-static {p1, v0}, Lcom/g/gysdk/view/b;->a(Lcom/g/gysdk/view/b;Ljava/lang/String;)V

    sget-object p1, Lcom/g/gysdk/GyErrorCode;->PRIVACY_NOT_CHECKED:Lcom/g/gysdk/GyErrorCode;

    iget-object v1, p0, Lcom/g/gysdk/view/b$4;->a:Lcom/g/gysdk/view/b;

    invoke-static {v1}, Lcom/g/gysdk/view/b;->e(Lcom/g/gysdk/view/b;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, p1, v1, v0}, Lcom/g/gysdk/a/b;->a(Ljava/lang/String;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_3
    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/g/gysdk/view/b$4;->a:Lcom/g/gysdk/view/b;

    const-string v0, "loginOnClickListener\u5f02\u5e38"

    invoke-static {p1, v0}, Lcom/g/gysdk/view/b;->a(Lcom/g/gysdk/view/b;Ljava/lang/String;)V

    sget-object p1, Lcom/g/gysdk/GyErrorCode;->ON_CLICK_EXCEPTION:Lcom/g/gysdk/GyErrorCode;

    iget-object v1, p0, Lcom/g/gysdk/view/b$4;->a:Lcom/g/gysdk/view/b;

    invoke-static {v1}, Lcom/g/gysdk/view/b;->e(Lcom/g/gysdk/view/b;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, p1, v1, v0}, Lcom/g/gysdk/a/b;->a(Ljava/lang/String;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_4
    iget-object p1, p0, Lcom/g/gysdk/view/b$4;->a:Lcom/g/gysdk/view/b;

    if-eqz v3, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UI\u4e0d\u5408\u89c4\u4e0d\u80fd\u767b\u5f55\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/g/gysdk/view/b;->a(Lcom/g/gysdk/view/b;Ljava/lang/String;)V

    sget-object p1, Lcom/g/gysdk/GyErrorCode;->UI_NOT_COMPLIANCED:Lcom/g/gysdk/GyErrorCode;

    iget-object v0, p0, Lcom/g/gysdk/view/b$4;->a:Lcom/g/gysdk/view/b;

    invoke-static {v0}, Lcom/g/gysdk/view/b;->e(Lcom/g/gysdk/view/b;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "UI\u4e0d\u5408\u89c4\u4e0d\u80fd\u767b\u5f55 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, p1, v0, v1}, Lcom/g/gysdk/a/b;->a(Ljava/lang/String;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_5
    invoke-static {p1}, Lcom/g/gysdk/view/b;->f(Lcom/g/gysdk/view/b;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_6

    new-instance p1, Lcom/g/gysdk/b;

    sget-object v0, Lcom/g/gysdk/GyCode;->LOGIN_ERROR:Lcom/g/gysdk/GyCode;

    sget-object v1, Lcom/g/gysdk/GyErrorCode;->OPERATE_DOING:Lcom/g/gysdk/GyErrorCode;

    const-string v2, "\u6b63\u5728\u767b\u5f55\u4e2d"

    invoke-direct {p1, v0, v1, v2}, Lcom/g/gysdk/b;-><init>(Lcom/g/gysdk/GyCode;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;)V

    invoke-static {}, Lcom/g/gysdk/a/t;->a()Lcom/g/gysdk/a/t;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/a/t;->f()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v4, v0}, Lcom/g/gysdk/b;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/g/gysdk/b;

    move-result-object p1

    iget-object v0, p0, Lcom/g/gysdk/view/b$4;->a:Lcom/g/gysdk/view/b;

    invoke-static {v0}, Lcom/g/gysdk/view/b;->b(Lcom/g/gysdk/view/b;)Lcom/g/gysdk/a;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1, v0, p1}, Lcom/g/gysdk/a;->a(ZLcom/g/gysdk/a;Lcom/g/gysdk/b;)V

    return-void

    :cond_6
    iget-object p1, p0, Lcom/g/gysdk/view/b$4;->a:Lcom/g/gysdk/view/b;

    invoke-static {p1}, Lcom/g/gysdk/view/b;->f(Lcom/g/gysdk/view/b;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object p1

    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    invoke-static {}, Lcom/g/gysdk/a/t;->a()Lcom/g/gysdk/a/t;

    move-result-object p1

    iget-object v2, p0, Lcom/g/gysdk/view/b$4;->a:Lcom/g/gysdk/view/b;

    invoke-static {v2}, Lcom/g/gysdk/view/b;->g(Lcom/g/gysdk/view/b;)I

    move-result v2

    new-instance v3, Lcom/g/gysdk/view/b$4$1;

    invoke-direct {v3, p0}, Lcom/g/gysdk/view/b$4$1;-><init>(Lcom/g/gysdk/view/b$4;)V

    invoke-virtual {p1, v0, v1, v2, v3}, Lcom/g/gysdk/a/t;->b(JILcom/g/gysdk/a/s;)V

    return-void
.end method

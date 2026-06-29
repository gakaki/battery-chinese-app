.class public Lcom/g/gysdk/cta/b;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/g/gysdk/cta/AuthPageListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/g/gysdk/cta/b$a;,
        Lcom/g/gysdk/cta/b$b;
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field private a:Lcom/g/gysdk/cta/ELoginThemeConfig;

.field private b:Lcom/g/gysdk/a;

.field private c:I

.field private final d:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/cmic/sso/sdk/AuthRegisterViewConfig;",
            ">;"
        }
    .end annotation
.end field

.field private e:Lcom/g/gysdk/cta/b$a;

.field private f:Lcom/g/gysdk/cta/AuthPageListener;


# direct methods
.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/g/gysdk/cta/b;->d:Ljava/util/HashMap;

    return-void
.end method

.method synthetic constructor <init>(Lcom/g/gysdk/cta/b$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/g/gysdk/cta/b;-><init>()V

    return-void
.end method

.method public static a()Lcom/g/gysdk/cta/b;
    .locals 1

    invoke-static {}, Lcom/g/gysdk/cta/b$b;->a()Lcom/g/gysdk/cta/b;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public a(ILcom/g/gysdk/cta/ELoginThemeConfig;Lcom/g/gysdk/a;)V
    .locals 2

    if-nez p2, :cond_0

    const/4 p2, 0x0

    const/4 v0, 0x0

    invoke-static {p2, v0, p1, p3}, Lcom/g/gysdk/a/c;->a(ZLcom/g/gysdk/EloginActivityParam;ILcom/g/gysdk/a;)V

    return-void

    :cond_0
    iput-object p2, p0, Lcom/g/gysdk/cta/b;->a:Lcom/g/gysdk/cta/ELoginThemeConfig;

    iput-object p3, p0, Lcom/g/gysdk/cta/b;->b:Lcom/g/gysdk/a;

    iput p1, p0, Lcom/g/gysdk/cta/b;->c:I

    invoke-static {}, Lcom/g/gysdk/a/t;->a()Lcom/g/gysdk/a/t;

    move-result-object p1

    invoke-virtual {p1}, Lcom/g/gysdk/a/t;->e()Z

    move-result p1

    if-nez p1, :cond_1

    new-instance p1, Lcom/g/gysdk/b;

    sget-object p2, Lcom/g/gysdk/GyCode;->LOGIN_ERROR:Lcom/g/gysdk/GyCode;

    sget-object v0, Lcom/g/gysdk/GyErrorCode;->INVALID_PRELOGIN:Lcom/g/gysdk/GyErrorCode;

    const-string v1, "\u9884\u767b\u5f55\u65e0\u6548"

    invoke-direct {p1, p2, v0, v1}, Lcom/g/gysdk/b;-><init>(Lcom/g/gysdk/GyCode;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;)V

    const-string p2, "eLogin"

    const-string v0, ""

    invoke-virtual {p1, p2, v0}, Lcom/g/gysdk/b;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/g/gysdk/b;

    move-result-object p1

    invoke-static {p3, p1}, Lcom/g/gysdk/a;->a(Lcom/g/gysdk/a;Lcom/g/gysdk/b;)V

    return-void

    :cond_1
    invoke-static {}, Lcom/g/gysdk/view/ELoginActivity;->start()V

    return-void
.end method

.method public a(Lcom/g/gysdk/cta/AuthPageListener;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/cta/b;->f:Lcom/g/gysdk/cta/AuthPageListener;

    return-void
.end method

.method public a(Lcom/g/gysdk/cta/ELoginThemeConfig;Lcom/g/gysdk/a;)V
    .locals 3

    iput-object p1, p0, Lcom/g/gysdk/cta/b;->a:Lcom/g/gysdk/cta/ELoginThemeConfig;

    iput-object p2, p0, Lcom/g/gysdk/cta/b;->b:Lcom/g/gysdk/a;

    const/16 p1, 0x1388

    iput p1, p0, Lcom/g/gysdk/cta/b;->c:I

    invoke-static {}, Lcom/g/gysdk/a/t;->a()Lcom/g/gysdk/a/t;

    move-result-object p1

    invoke-virtual {p1}, Lcom/g/gysdk/a/t;->e()Z

    move-result p1

    if-nez p1, :cond_0

    new-instance p1, Lcom/g/gysdk/b;

    sget-object v0, Lcom/g/gysdk/GyCode;->LOGIN_ERROR:Lcom/g/gysdk/GyCode;

    sget-object v1, Lcom/g/gysdk/GyErrorCode;->INVALID_PRELOGIN:Lcom/g/gysdk/GyErrorCode;

    const-string v2, "\u9884\u767b\u5f55\u65e0\u6548"

    invoke-direct {p1, v0, v1, v2}, Lcom/g/gysdk/b;-><init>(Lcom/g/gysdk/GyCode;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;)V

    const-string v0, "eLogin"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lcom/g/gysdk/b;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/g/gysdk/b;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/g/gysdk/a;->a(Lcom/g/gysdk/a;Lcom/g/gysdk/b;)V

    return-void

    :cond_0
    invoke-static {}, Lcom/g/gysdk/view/ELoginActivity;->start()V

    return-void
.end method

.method public a(Lcom/g/gysdk/cta/b$a;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/cta/b;->e:Lcom/g/gysdk/cta/b$a;

    return-void
.end method

.method public a(Ljava/lang/String;Lcom/cmic/sso/sdk/AuthRegisterViewConfig;)V
    .locals 1

    :try_start_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/g/gysdk/cta/b;->d:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_1
    :goto_0
    const-string p1, "id\u6216viewConfig\u4e3a\u7a7a"

    invoke-static {p1}, Lcom/g/gysdk/a/au;->b(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public b()V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/g/gysdk/cta/b;->e:Lcom/g/gysdk/cta/b$a;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/g/gysdk/cta/b$a;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    invoke-static {v0}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public c()V
    .locals 2

    invoke-virtual {p0}, Lcom/g/gysdk/cta/b;->b()V

    const/4 v0, 0x0

    :try_start_0
    iput-object v0, p0, Lcom/g/gysdk/cta/b;->a:Lcom/g/gysdk/cta/ELoginThemeConfig;

    iget-object v1, p0, Lcom/g/gysdk/cta/b;->d:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    iput-object v0, p0, Lcom/g/gysdk/cta/b;->e:Lcom/g/gysdk/cta/b$a;

    iput-object v0, p0, Lcom/g/gysdk/cta/b;->f:Lcom/g/gysdk/cta/AuthPageListener;

    const-string v0, "GyELoginHelper"

    const-string v1, "cancelELogin"

    invoke-static {v0, v1}, Lcom/g/gysdk/a/au;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    invoke-static {v0}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public d()V
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/cta/b;->d:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    return-void
.end method

.method public e()Ljava/util/HashMap;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/cmic/sso/sdk/AuthRegisterViewConfig;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/g/gysdk/cta/b;->d:Ljava/util/HashMap;

    return-object v0
.end method

.method public f()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/g/gysdk/cta/b;->e:Lcom/g/gysdk/cta/b$a;

    return-void
.end method

.method public g()Lcom/g/gysdk/cta/ELoginThemeConfig;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/cta/b;->a:Lcom/g/gysdk/cta/ELoginThemeConfig;

    return-object v0
.end method

.method public h()Lcom/g/gysdk/a;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/cta/b;->b:Lcom/g/gysdk/a;

    return-object v0
.end method

.method public i()I
    .locals 1

    iget v0, p0, Lcom/g/gysdk/cta/b;->c:I

    return v0
.end method

.method public j()Z
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/g/gysdk/cta/b;->e:Lcom/g/gysdk/cta/b$a;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/g/gysdk/cta/b$a;->c()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception v0

    invoke-static {v0}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public k()V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/g/gysdk/cta/b;->e:Lcom/g/gysdk/cta/b$a;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/g/gysdk/cta/b$a;->b()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    invoke-static {v0}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public onAuthActivityCreate(Landroid/app/Activity;)V
    .locals 2

    :try_start_0
    const-string v0, "GyELoginHelper"

    const-string v1, "onAuthActivityCreate"

    invoke-static {v0, v1}, Lcom/g/gysdk/a/au;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/g/gysdk/cta/b;->f:Lcom/g/gysdk/cta/AuthPageListener;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/g/gysdk/cta/AuthPageListener;->onAuthActivityCreate(Landroid/app/Activity;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onAuthActivityCreate:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Object;)V

    return-void
.end method

.method public onAuthWebActivityCreate(Landroid/app/Activity;)V
    .locals 2

    :try_start_0
    const-string v0, "GyELoginHelper"

    const-string v1, "onAuthWebActivityCreate"

    invoke-static {v0, v1}, Lcom/g/gysdk/a/au;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/g/gysdk/cta/b;->f:Lcom/g/gysdk/cta/AuthPageListener;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lcom/g/gysdk/cta/AuthPageListener;->onAuthWebActivityCreate(Landroid/app/Activity;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onAuthWebActivityCreate:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Object;)V

    return-void
.end method

.method public onLoginButtonClick()V
    .locals 3

    :try_start_0
    const-string v0, "GyELoginHelper"

    const-string v1, "onLoginButtonClick"

    invoke-static {v0, v1}, Lcom/g/gysdk/a/au;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/g/gysdk/cta/b;->f:Lcom/g/gysdk/cta/AuthPageListener;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/g/gysdk/cta/AuthPageListener;->onLoginButtonClick()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    invoke-static {v0}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onLoginButtonClick:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Object;)V

    return-void
.end method

.method public onPrivacyCheckBoxClick(Z)V
    .locals 3

    const-string v0, "onPrivacyCheckBoxClick:"

    :try_start_0
    const-string v1, "GyELoginHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/g/gysdk/a/au;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/g/gysdk/cta/b;->f:Lcom/g/gysdk/cta/AuthPageListener;

    if-eqz v1, :cond_0

    invoke-interface {v1, p1}, Lcom/g/gysdk/cta/AuthPageListener;->onPrivacyCheckBoxClick(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Object;)V

    return-void
.end method

.method public onPrivacyClick(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    const-string v0, "onPrivacyClick:"

    :try_start_0
    const-string v1, "GyELoginHelper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/g/gysdk/a/au;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/g/gysdk/cta/b;->f:Lcom/g/gysdk/cta/AuthPageListener;

    if-eqz v1, :cond_0

    invoke-interface {v1, p1, p2}, Lcom/g/gysdk/cta/AuthPageListener;->onPrivacyClick(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Object;)V

    return-void
.end method

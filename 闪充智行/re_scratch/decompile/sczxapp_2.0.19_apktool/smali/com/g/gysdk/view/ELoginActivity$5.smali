.class Lcom/g/gysdk/view/ELoginActivity$5;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/view/ELoginActivity;->c()V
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

    iput-object p1, p0, Lcom/g/gysdk/view/ELoginActivity$5;->a:Lcom/g/gysdk/view/ELoginActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    new-instance p1, Lcom/g/gysdk/b;

    sget-object v0, Lcom/g/gysdk/GyCode;->LOGIN_ERROR:Lcom/g/gysdk/GyCode;

    sget-object v1, Lcom/g/gysdk/GyErrorCode;->SWITCH_LOGIN_PAGE:Lcom/g/gysdk/GyErrorCode;

    const-string v2, "\u70b9\u51fb\u5207\u6362"

    invoke-direct {p1, v0, v1, v2}, Lcom/g/gysdk/b;-><init>(Lcom/g/gysdk/GyCode;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;)V

    invoke-static {}, Lcom/g/gysdk/a/t;->a()Lcom/g/gysdk/a/t;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/a/t;->f()Ljava/lang/String;

    move-result-object v0

    const-string v1, "eLogin"

    invoke-virtual {p1, v1, v0}, Lcom/g/gysdk/b;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/g/gysdk/b;

    move-result-object p1

    invoke-static {}, Lcom/g/gysdk/cta/b;->a()Lcom/g/gysdk/cta/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/cta/b;->h()Lcom/g/gysdk/a;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/g/gysdk/a;->a(Lcom/g/gysdk/a;Lcom/g/gysdk/b;)V

    return-void
.end method

.class Lcom/g/gysdk/view/ELoginActivity$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/g/gysdk/view/ELoginActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "a"
.end annotation


# instance fields
.field private a:Lcom/cmic/sso/sdk/AuthRegisterViewConfig;


# direct methods
.method public constructor <init>(Lcom/cmic/sso/sdk/AuthRegisterViewConfig;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/g/gysdk/view/ELoginActivity$a;->a:Lcom/cmic/sso/sdk/AuthRegisterViewConfig;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity$a;->a:Lcom/cmic/sso/sdk/AuthRegisterViewConfig;

    invoke-virtual {v0}, Lcom/cmic/sso/sdk/AuthRegisterViewConfig;->getCustomInterface()Lcom/cmic/sso/sdk/utils/rglistener/CustomInterface;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity$a;->a:Lcom/cmic/sso/sdk/AuthRegisterViewConfig;

    invoke-virtual {v0}, Lcom/cmic/sso/sdk/AuthRegisterViewConfig;->getCustomInterface()Lcom/cmic/sso/sdk/utils/rglistener/CustomInterface;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/cmic/sso/sdk/utils/rglistener/CustomInterface;->onClick(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    return-void
.end method

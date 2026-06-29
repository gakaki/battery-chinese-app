.class Lcom/g/gysdk/view/ELoginActivity$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/g/gysdk/cta/b$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/view/ELoginActivity;->a()V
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

    iput-object p1, p0, Lcom/g/gysdk/view/ELoginActivity$3;->a:Lcom/g/gysdk/view/ELoginActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity$3;->a:Lcom/g/gysdk/view/ELoginActivity;

    invoke-virtual {v0}, Lcom/g/gysdk/view/ELoginActivity;->finish()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    invoke-static {v0}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public b()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity$3;->a:Lcom/g/gysdk/view/ELoginActivity;

    invoke-static {v0}, Lcom/g/gysdk/view/ELoginActivity;->g(Lcom/g/gysdk/view/ELoginActivity;)Landroid/widget/RelativeLayout;

    move-result-object v0

    new-instance v1, Lcom/g/gysdk/view/ELoginActivity$3$1;

    invoke-direct {v1, p0}, Lcom/g/gysdk/view/ELoginActivity$3$1;-><init>(Lcom/g/gysdk/view/ELoginActivity$3;)V

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    invoke-static {v0}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public c()Z
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginActivity$3;->a:Lcom/g/gysdk/view/ELoginActivity;

    invoke-static {v0}, Lcom/g/gysdk/view/ELoginActivity;->b(Lcom/g/gysdk/view/ELoginActivity;)Landroid/widget/CheckBox;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception v0

    invoke-static {v0}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    return v0
.end method

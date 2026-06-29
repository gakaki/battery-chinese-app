.class Lcom/g/gysdk/view/ELoginWebActivity$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/view/ELoginWebActivity;->b()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/g/gysdk/view/ELoginWebActivity;


# direct methods
.method constructor <init>(Lcom/g/gysdk/view/ELoginWebActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/view/ELoginWebActivity$1;->a:Lcom/g/gysdk/view/ELoginWebActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    :try_start_0
    iget-object p1, p0, Lcom/g/gysdk/view/ELoginWebActivity$1;->a:Lcom/g/gysdk/view/ELoginWebActivity;

    invoke-static {p1}, Lcom/g/gysdk/view/ELoginWebActivity;->a(Lcom/g/gysdk/view/ELoginWebActivity;)Landroid/webkit/WebView;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/g/gysdk/view/ELoginWebActivity$1;->a:Lcom/g/gysdk/view/ELoginWebActivity;

    invoke-static {p1}, Lcom/g/gysdk/view/ELoginWebActivity;->a(Lcom/g/gysdk/view/ELoginWebActivity;)Landroid/webkit/WebView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/webkit/WebView;->canGoBack()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/g/gysdk/view/ELoginWebActivity$1;->a:Lcom/g/gysdk/view/ELoginWebActivity;

    invoke-static {p1}, Lcom/g/gysdk/view/ELoginWebActivity;->a(Lcom/g/gysdk/view/ELoginWebActivity;)Landroid/webkit/WebView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/webkit/WebView;->goBack()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    invoke-static {p1}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    :cond_0
    iget-object p1, p0, Lcom/g/gysdk/view/ELoginWebActivity$1;->a:Lcom/g/gysdk/view/ELoginWebActivity;

    invoke-virtual {p1}, Lcom/g/gysdk/view/ELoginWebActivity;->finish()V

    return-void
.end method

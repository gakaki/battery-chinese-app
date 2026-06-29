.class Lcom/ali/telescope/internal/plugins/g/b$1;
.super Ljava/lang/Object;
.source "SmoothPlugin.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ali/telescope/internal/plugins/g/b;->onCreate(Landroid/app/Application;Lcom/ali/telescope/base/plugin/ITelescopeContext;Lorg/json/JSONObject;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ali/telescope/internal/plugins/g/b;

.field c:S

.field final synthetic d:Lcom/ali/telescope/base/plugin/ITelescopeContext;


# direct methods
.method constructor <init>(Lcom/ali/telescope/internal/plugins/g/b;Lcom/ali/telescope/base/plugin/ITelescopeContext;)V
    .locals 0

    .line 193
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/g/b$1;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iput-object p2, p0, Lcom/ali/telescope/internal/plugins/g/b$1;->d:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 194
    iput-short p1, p0, Lcom/ali/telescope/internal/plugins/g/b$1;->c:S

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 1

    .line 197
    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/g/b$1;->a:Lcom/ali/telescope/internal/plugins/g/b;

    invoke-virtual {p2, p1}, Lcom/ali/telescope/internal/plugins/g/b;->a(Landroid/app/Activity;)V

    const-string p2, "onCreate - > onActivityCreated"

    .line 198
    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object p2

    const-string v0, "SmoothPlugin"

    invoke-static {v0, p2}, Lcom/ali/telescope/util/TelescopeLog;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 199
    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/g/b$1;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$1;->d:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    invoke-interface {v0}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->getNameConverter()Lcom/ali/telescope/base/plugin/INameConverter;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/ali/telescope/data/PageGetter;->getPageName(Landroid/app/Activity;Lcom/ali/telescope/base/plugin/INameConverter;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/ali/telescope/internal/plugins/g/b;->a(Lcom/ali/telescope/internal/plugins/g/b;Ljava/lang/String;)Ljava/lang/String;

    .line 200
    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/g/b$1;->a:Lcom/ali/telescope/internal/plugins/g/b;

    invoke-static {p1}, Lcom/ali/telescope/data/PageGetter;->getPageHashCode(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/ali/telescope/internal/plugins/g/b;->b(Lcom/ali/telescope/internal/plugins/g/b;Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 1

    .line 241
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$1;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget-boolean v0, v0, Lcom/ali/telescope/internal/plugins/g/b;->O:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$1;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget-boolean v0, v0, Lcom/ali/telescope/internal/plugins/g/b;->L:Z

    if-eqz v0, :cond_1

    .line 242
    :cond_0
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$1;->a:Lcom/ali/telescope/internal/plugins/g/b;

    invoke-virtual {v0}, Lcom/ali/telescope/internal/plugins/g/b;->q()V

    .line 244
    :cond_1
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$1;->a:Lcom/ali/telescope/internal/plugins/g/b;

    invoke-virtual {v0, p1}, Lcom/ali/telescope/internal/plugins/g/b;->onActivityPaused(Landroid/app/Activity;)V

    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 1

    .line 236
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$1;->a:Lcom/ali/telescope/internal/plugins/g/b;

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p1

    iput-object p1, v0, Lcom/ali/telescope/internal/plugins/g/b;->a:Landroid/view/View;

    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 4

    .line 205
    iget-short v0, p0, Lcom/ali/telescope/internal/plugins/g/b$1;->c:S

    add-int/lit8 v0, v0, 0x1

    int-to-short v0, v0

    iput-short v0, p0, Lcom/ali/telescope/internal/plugins/g/b$1;->c:S

    .line 206
    instance-of v0, p1, Landroid/app/TabActivity;

    if-nez v0, :cond_2

    .line 208
    :try_start_0
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$1;->a:Lcom/ali/telescope/internal/plugins/g/b;

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v1

    iput-object v1, v0, Lcom/ali/telescope/internal/plugins/g/b;->a:Landroid/view/View;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    .line 212
    :goto_0
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$1;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/g/b;->a:Landroid/view/View;

    if-eqz v0, :cond_1

    .line 213
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$1;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget-object v1, v0, Lcom/ali/telescope/internal/plugins/g/b;->a:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    iput-object v1, v0, Lcom/ali/telescope/internal/plugins/g/b;->a:Landroid/view/ViewTreeObserver;

    .line 215
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$1;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/g/b;->a:Landroid/view/ViewTreeObserver;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$1;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/g/b;->a:Landroid/view/ViewTreeObserver;

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 216
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$1;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/g/b;->a:Landroid/view/ViewTreeObserver;

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/g/b$1;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget-object v1, v1, Lcom/ali/telescope/internal/plugins/g/b;->a:Lcom/ali/telescope/internal/plugins/g/b$b;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 217
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$1;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget v1, v0, Lcom/ali/telescope/internal/plugins/g/b;->s:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lcom/ali/telescope/internal/plugins/g/b;->s:I

    .line 218
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$1;->a:Lcom/ali/telescope/internal/plugins/g/b;

    new-instance v1, Lcom/ali/telescope/internal/plugins/g/b$b;

    iget v2, v0, Lcom/ali/telescope/internal/plugins/g/b;->s:I

    invoke-direct {v1, v0, v2}, Lcom/ali/telescope/internal/plugins/g/b$b;-><init>(Lcom/ali/telescope/internal/plugins/g/b;I)V

    iput-object v1, v0, Lcom/ali/telescope/internal/plugins/g/b;->a:Lcom/ali/telescope/internal/plugins/g/b$b;

    .line 219
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$1;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/g/b;->a:Landroid/view/ViewTreeObserver;

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/g/b$1;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget-object v1, v1, Lcom/ali/telescope/internal/plugins/g/b;->a:Lcom/ali/telescope/internal/plugins/g/b$b;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 225
    :cond_0
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 226
    invoke-virtual {v0}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object v1

    .line 227
    instance-of v2, v1, Lcom/ali/telescope/internal/plugins/g/b$c;

    if-nez v2, :cond_2

    .line 228
    new-instance v2, Lcom/ali/telescope/internal/plugins/g/b$c;

    iget-object v3, p0, Lcom/ali/telescope/internal/plugins/g/b$1;->a:Lcom/ali/telescope/internal/plugins/g/b;

    invoke-direct {v2, v3, v1}, Lcom/ali/telescope/internal/plugins/g/b$c;-><init>(Lcom/ali/telescope/internal/plugins/g/b;Landroid/view/Window$Callback;)V

    invoke-virtual {v0, v2}, Landroid/view/Window;->setCallback(Landroid/view/Window$Callback;)V

    goto :goto_1

    :cond_1
    return-void

    .line 231
    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$1;->a:Lcom/ali/telescope/internal/plugins/g/b;

    invoke-virtual {v0, p1}, Lcom/ali/telescope/internal/plugins/g/b;->onActivityStarted(Landroid/app/Activity;)V

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 1

    .line 249
    iget-short p1, p0, Lcom/ali/telescope/internal/plugins/g/b$1;->c:S

    add-int/lit8 p1, p1, -0x1

    int-to-short p1, p1

    iput-short p1, p0, Lcom/ali/telescope/internal/plugins/g/b$1;->c:S

    if-nez p1, :cond_0

    .line 251
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/g/b$1;->a:Lcom/ali/telescope/internal/plugins/g/b;

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/ali/telescope/internal/plugins/g/b;->a:Landroid/view/View;

    .line 252
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/g/b$1;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget-object p1, p1, Lcom/ali/telescope/internal/plugins/g/b;->b:Ljava/util/WeakHashMap;

    invoke-virtual {p1}, Ljava/util/WeakHashMap;->clear()V

    .line 253
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/g/b$1;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iput-object v0, p1, Lcom/ali/telescope/internal/plugins/g/b;->c:Landroid/view/View;

    :cond_0
    return-void
.end method

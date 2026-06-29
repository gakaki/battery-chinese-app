.class Lcom/ali/telescope/internal/plugins/g/b$c;
.super Ljava/lang/Object;
.source "SmoothPlugin.java"

# interfaces
.implements Landroid/view/Window$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/internal/plugins/g/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "c"
.end annotation


# instance fields
.field a:Landroid/view/Window$Callback;

.field final synthetic a:Lcom/ali/telescope/internal/plugins/g/b;


# direct methods
.method public constructor <init>(Lcom/ali/telescope/internal/plugins/g/b;Landroid/view/Window$Callback;)V
    .locals 0

    .line 949
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/g/b$c;->a:Lcom/ali/telescope/internal/plugins/g/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 950
    iput-object p2, p0, Lcom/ali/telescope/internal/plugins/g/b$c;->a:Landroid/view/Window$Callback;

    return-void
.end method


# virtual methods
.method public dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 988
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$c;->a:Landroid/view/Window$Callback;

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 3

    .line 958
    :try_start_0
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$c;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/g/b$c;->a:Landroid/view/Window$Callback;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, p1}, Lcom/ali/telescope/internal/plugins/g/b;->a(Landroid/view/Window$Callback;Landroid/view/MotionEvent;Landroid/view/KeyEvent;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    .line 960
    invoke-static {p1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "SmoothPluginfindbug"

    invoke-static {p1, v0}, Lcom/ali/telescope/util/TelescopeLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return v1
.end method

.method public dispatchKeyShortcutEvent(Landroid/view/KeyEvent;)Z
    .locals 1

    .line 967
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$c;->a:Landroid/view/Window$Callback;

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->dispatchKeyShortcutEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public dispatchPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)Z
    .locals 1

    .line 994
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$c;->a:Landroid/view/Window$Callback;

    .line 995
    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->dispatchPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)Z

    move-result p1

    return p1
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 973
    :try_start_0
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$c;->a:Lcom/ali/telescope/internal/plugins/g/b;

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/g/b$c;->a:Landroid/view/Window$Callback;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Lcom/ali/telescope/internal/plugins/g/b;->a(Landroid/view/Window$Callback;Landroid/view/MotionEvent;Landroid/view/KeyEvent;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    .line 975
    invoke-static {p1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "SmoothPluginfindbug"

    invoke-static {p1, v0}, Lcom/ali/telescope/util/TelescopeLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    return v1
.end method

.method public dispatchTrackballEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 982
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$c;->a:Landroid/view/Window$Callback;

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->dispatchTrackballEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public onActionModeFinished(Landroid/view/ActionMode;)V
    .locals 1

    .line 1078
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$c;->a:Landroid/view/Window$Callback;

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->onActionModeFinished(Landroid/view/ActionMode;)V

    return-void
.end method

.method public onActionModeStarted(Landroid/view/ActionMode;)V
    .locals 1

    .line 1073
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$c;->a:Landroid/view/Window$Callback;

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->onActionModeStarted(Landroid/view/ActionMode;)V

    return-void
.end method

.method public onAttachedToWindow()V
    .locals 1

    .line 1042
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$c;->a:Landroid/view/Window$Callback;

    invoke-interface {v0}, Landroid/view/Window$Callback;->onAttachedToWindow()V

    return-void
.end method

.method public onContentChanged()V
    .locals 1

    .line 1032
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$c;->a:Landroid/view/Window$Callback;

    invoke-interface {v0}, Landroid/view/Window$Callback;->onContentChanged()V

    return-void
.end method

.method public onCreatePanelMenu(ILandroid/view/Menu;)Z
    .locals 1

    .line 1006
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$c;->a:Landroid/view/Window$Callback;

    invoke-interface {v0, p1, p2}, Landroid/view/Window$Callback;->onCreatePanelMenu(ILandroid/view/Menu;)Z

    move-result p1

    return p1
.end method

.method public onCreatePanelView(I)Landroid/view/View;
    .locals 1

    .line 1000
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$c;->a:Landroid/view/Window$Callback;

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->onCreatePanelView(I)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onDetachedFromWindow()V
    .locals 1

    .line 1047
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$c;->a:Landroid/view/Window$Callback;

    invoke-interface {v0}, Landroid/view/Window$Callback;->onDetachedFromWindow()V

    return-void
.end method

.method public onMenuItemSelected(ILandroid/view/MenuItem;)Z
    .locals 1

    .line 1021
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$c;->a:Landroid/view/Window$Callback;

    invoke-interface {v0, p1, p2}, Landroid/view/Window$Callback;->onMenuItemSelected(ILandroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

.method public onMenuOpened(ILandroid/view/Menu;)Z
    .locals 1

    .line 1016
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$c;->a:Landroid/view/Window$Callback;

    invoke-interface {v0, p1, p2}, Landroid/view/Window$Callback;->onMenuOpened(ILandroid/view/Menu;)Z

    move-result p1

    return p1
.end method

.method public onPanelClosed(ILandroid/view/Menu;)V
    .locals 1

    .line 1052
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$c;->a:Landroid/view/Window$Callback;

    invoke-interface {v0, p1, p2}, Landroid/view/Window$Callback;->onPanelClosed(ILandroid/view/Menu;)V

    return-void
.end method

.method public onPreparePanel(ILandroid/view/View;Landroid/view/Menu;)Z
    .locals 1

    .line 1011
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$c;->a:Landroid/view/Window$Callback;

    invoke-interface {v0, p1, p2, p3}, Landroid/view/Window$Callback;->onPreparePanel(ILandroid/view/View;Landroid/view/Menu;)Z

    move-result p1

    return p1
.end method

.method public onProvideKeyboardShortcuts(Ljava/util/List;Landroid/view/Menu;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/view/KeyboardShortcutGroup;",
            ">;",
            "Landroid/view/Menu;",
            "I)V"
        }
    .end annotation

    return-void
.end method

.method public onSearchRequested()Z
    .locals 1

    .line 1057
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$c;->a:Landroid/view/Window$Callback;

    invoke-interface {v0}, Landroid/view/Window$Callback;->onSearchRequested()Z

    move-result v0

    return v0
.end method

.method public onSearchRequested(Landroid/view/SearchEvent;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public onWindowAttributesChanged(Landroid/view/WindowManager$LayoutParams;)V
    .locals 1

    .line 1027
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$c;->a:Landroid/view/Window$Callback;

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->onWindowAttributesChanged(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 1

    .line 1037
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$c;->a:Landroid/view/Window$Callback;

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->onWindowFocusChanged(Z)V

    return-void
.end method

.method public onWindowStartingActionMode(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;
    .locals 1

    .line 1068
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$c;->a:Landroid/view/Window$Callback;

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->onWindowStartingActionMode(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;

    move-result-object p1

    return-object p1
.end method

.method public onWindowStartingActionMode(Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode;
    .locals 1

    .line 1084
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/g/b$c;->a:Landroid/view/Window$Callback;

    invoke-interface {v0, p1, p2}, Landroid/view/Window$Callback;->onWindowStartingActionMode(Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode;

    move-result-object p1

    return-object p1
.end method

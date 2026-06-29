.class Lio/dcloud/feature/nativeObj/NativeView$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/nativeObj/NativeView;->onConfigurationChanged(Landroid/content/res/Configuration;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/nativeObj/NativeView;


# direct methods
.method constructor <init>(Lio/dcloud/feature/nativeObj/NativeView;)V
    .locals 0

    iput-object p1, p0, Lio/dcloud/feature/nativeObj/NativeView$1;->this$0:Lio/dcloud/feature/nativeObj/NativeView;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lio/dcloud/feature/nativeObj/NativeView$1;->this$0:Lio/dcloud/feature/nativeObj/NativeView;

    .line 1
    iget-object v1, v0, Lio/dcloud/feature/nativeObj/NativeView;->mApp:Lio/dcloud/common/DHInterface/IApp;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Lio/dcloud/common/DHInterface/IAppInfo;->getInt(I)I

    move-result v1

    iput v1, v0, Lio/dcloud/feature/nativeObj/NativeView;->mAppScreenWidth:I

    iget-object v0, p0, Lio/dcloud/feature/nativeObj/NativeView$1;->this$0:Lio/dcloud/feature/nativeObj/NativeView;

    .line 2
    iget-object v1, v0, Lio/dcloud/feature/nativeObj/NativeView;->mApp:Lio/dcloud/common/DHInterface/IApp;

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Lio/dcloud/common/DHInterface/IAppInfo;->getInt(I)I

    move-result v1

    iput v1, v0, Lio/dcloud/feature/nativeObj/NativeView;->mAppScreenHeight:I

    iget-object v0, p0, Lio/dcloud/feature/nativeObj/NativeView$1;->this$0:Lio/dcloud/feature/nativeObj/NativeView;

    .line 3
    iget-object v0, v0, Lio/dcloud/feature/nativeObj/NativeView;->mWebView:Lio/dcloud/common/DHInterface/IWebview;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lio/dcloud/common/DHInterface/IWebview;->obtainFrameView()Lio/dcloud/common/DHInterface/IFrameView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/nativeObj/NativeView$1;->this$0:Lio/dcloud/feature/nativeObj/NativeView;

    .line 4
    invoke-virtual {v0}, Lio/dcloud/feature/nativeObj/NativeView;->init()V

    iget-object v0, p0, Lio/dcloud/feature/nativeObj/NativeView$1;->this$0:Lio/dcloud/feature/nativeObj/NativeView;

    .line 5
    invoke-static {v0}, Lio/dcloud/feature/nativeObj/NativeView;->access$000(Lio/dcloud/feature/nativeObj/NativeView;)V

    iget-object v0, p0, Lio/dcloud/feature/nativeObj/NativeView$1;->this$0:Lio/dcloud/feature/nativeObj/NativeView;

    .line 6
    invoke-virtual {v0}, Lio/dcloud/feature/nativeObj/NativeView;->configurationCange()V

    iget-object v0, p0, Lio/dcloud/feature/nativeObj/NativeView$1;->this$0:Lio/dcloud/feature/nativeObj/NativeView;

    .line 7
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->requestLayout()V

    iget-object v0, p0, Lio/dcloud/feature/nativeObj/NativeView$1;->this$0:Lio/dcloud/feature/nativeObj/NativeView;

    .line 8
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->invalidate()V

    :cond_0
    iget-object v0, p0, Lio/dcloud/feature/nativeObj/NativeView$1;->this$0:Lio/dcloud/feature/nativeObj/NativeView;

    .line 10
    iget-object v0, v0, Lio/dcloud/feature/nativeObj/NativeView;->mCanvasView:Lio/dcloud/feature/nativeObj/NativeView$NativeCanvasView;

    if-eqz v0, :cond_1

    .line 11
    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    iget-object v0, p0, Lio/dcloud/feature/nativeObj/NativeView$1;->this$0:Lio/dcloud/feature/nativeObj/NativeView;

    .line 12
    iget-object v0, v0, Lio/dcloud/feature/nativeObj/NativeView;->mCanvasView:Lio/dcloud/feature/nativeObj/NativeView$NativeCanvasView;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    :cond_1
    return-void
.end method

.class Lio/dcloud/feature/nativeObj/NativeView$5;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/nativeObj/NativeView;->clearNativeViewData()V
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

    iput-object p1, p0, Lio/dcloud/feature/nativeObj/NativeView$5;->this$0:Lio/dcloud/feature/nativeObj/NativeView;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lio/dcloud/feature/nativeObj/NativeView$5;->this$0:Lio/dcloud/feature/nativeObj/NativeView;

    const/16 v1, 0x8

    .line 1
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    iget-object v0, p0, Lio/dcloud/feature/nativeObj/NativeView$5;->this$0:Lio/dcloud/feature/nativeObj/NativeView;

    .line 2
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/nativeObj/NativeView$5;->this$0:Lio/dcloud/feature/nativeObj/NativeView;

    .line 3
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lio/dcloud/feature/nativeObj/NativeView$5;->this$0:Lio/dcloud/feature/nativeObj/NativeView;

    .line 4
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_0
    iget-object v0, p0, Lio/dcloud/feature/nativeObj/NativeView$5;->this$0:Lio/dcloud/feature/nativeObj/NativeView;

    .line 6
    invoke-virtual {v0}, Lio/dcloud/feature/nativeObj/NativeView;->clearViewData()V

    iget-object v0, p0, Lio/dcloud/feature/nativeObj/NativeView$5;->this$0:Lio/dcloud/feature/nativeObj/NativeView;

    const/4 v1, 0x0

    .line 7
    iput-object v1, v0, Lio/dcloud/feature/nativeObj/NativeView;->mFrameViewParent:Lio/dcloud/common/DHInterface/IFrameView;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 9
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

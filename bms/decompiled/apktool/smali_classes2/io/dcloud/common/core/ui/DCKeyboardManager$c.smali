.class Lio/dcloud/common/core/ui/DCKeyboardManager$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/common/core/ui/DCKeyboardManager;->nativeEditTextFocus(Ljava/lang/String;Landroid/view/View;ZLjava/lang/String;F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lio/dcloud/common/core/ui/DCKeyboardManager;


# direct methods
.method constructor <init>(Lio/dcloud/common/core/ui/DCKeyboardManager;)V
    .locals 0

    iput-object p1, p0, Lio/dcloud/common/core/ui/DCKeyboardManager$c;->a:Lio/dcloud/common/core/ui/DCKeyboardManager;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lio/dcloud/common/core/ui/DCKeyboardManager$c;->a:Lio/dcloud/common/core/ui/DCKeyboardManager;

    .line 1
    invoke-static {v0}, Lio/dcloud/common/core/ui/DCKeyboardManager;->access$700(Lio/dcloud/common/core/ui/DCKeyboardManager;)I

    move-result v0

    iget-object v1, p0, Lio/dcloud/common/core/ui/DCKeyboardManager$c;->a:Lio/dcloud/common/core/ui/DCKeyboardManager;

    const/4 v2, 0x1

    .line 2
    invoke-virtual {v1, v0, v2}, Lio/dcloud/common/core/ui/DCKeyboardManager;->onKeyboardChanged(IZ)V

    return-void
.end method

.class Lcom/mtxny/ibms/loading/BaseDialog$4;
.super Lcom/mtxny/ibms/loading/ActivityLifecycleCallbacksHelper;
.source "BaseDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/loading/BaseDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/loading/BaseDialog;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/loading/BaseDialog;)V
    .locals 0

    .line 396
    iput-object p1, p0, Lcom/mtxny/ibms/loading/BaseDialog$4;->this$0:Lcom/mtxny/ibms/loading/BaseDialog;

    invoke-direct {p0}, Lcom/mtxny/ibms/loading/ActivityLifecycleCallbacksHelper;-><init>()V

    return-void
.end method


# virtual methods
.method public final onActivityDestroyed(Landroid/app/Activity;)V
    .locals 1

    .line 418
    invoke-super {p0, p1}, Lcom/mtxny/ibms/loading/ActivityLifecycleCallbacksHelper;->onActivityDestroyed(Landroid/app/Activity;)V

    .line 420
    iget-object v0, p0, Lcom/mtxny/ibms/loading/BaseDialog$4;->this$0:Lcom/mtxny/ibms/loading/BaseDialog;

    invoke-virtual {v0}, Lcom/mtxny/ibms/loading/BaseDialog;->getOwnerActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 421
    iget-object p1, p0, Lcom/mtxny/ibms/loading/BaseDialog$4;->this$0:Lcom/mtxny/ibms/loading/BaseDialog;

    invoke-virtual {p1}, Lcom/mtxny/ibms/loading/BaseDialog;->dismiss()V

    :cond_0
    return-void
.end method

.method public final onActivityPaused(Landroid/app/Activity;)V
    .locals 1

    .line 409
    invoke-super {p0, p1}, Lcom/mtxny/ibms/loading/ActivityLifecycleCallbacksHelper;->onActivityPaused(Landroid/app/Activity;)V

    .line 411
    iget-object v0, p0, Lcom/mtxny/ibms/loading/BaseDialog$4;->this$0:Lcom/mtxny/ibms/loading/BaseDialog;

    invoke-virtual {v0}, Lcom/mtxny/ibms/loading/BaseDialog;->getOwnerActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 412
    iget-object p1, p0, Lcom/mtxny/ibms/loading/BaseDialog$4;->this$0:Lcom/mtxny/ibms/loading/BaseDialog;

    invoke-virtual {p1}, Lcom/mtxny/ibms/loading/BaseDialog;->onPause()V

    :cond_0
    return-void
.end method

.method public final onActivityResumed(Landroid/app/Activity;)V
    .locals 1

    .line 400
    invoke-super {p0, p1}, Lcom/mtxny/ibms/loading/ActivityLifecycleCallbacksHelper;->onActivityResumed(Landroid/app/Activity;)V

    .line 402
    iget-object v0, p0, Lcom/mtxny/ibms/loading/BaseDialog$4;->this$0:Lcom/mtxny/ibms/loading/BaseDialog;

    invoke-virtual {v0}, Lcom/mtxny/ibms/loading/BaseDialog;->getOwnerActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 403
    iget-object p1, p0, Lcom/mtxny/ibms/loading/BaseDialog$4;->this$0:Lcom/mtxny/ibms/loading/BaseDialog;

    invoke-virtual {p1}, Lcom/mtxny/ibms/loading/BaseDialog;->onResume()V

    :cond_0
    return-void
.end method

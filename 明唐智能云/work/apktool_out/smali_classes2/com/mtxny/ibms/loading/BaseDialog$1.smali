.class Lcom/mtxny/ibms/loading/BaseDialog$1;
.super Ljava/lang/Object;
.source "BaseDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/loading/BaseDialog;-><init>(Landroid/content/Context;I)V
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

    .line 50
    iput-object p1, p0, Lcom/mtxny/ibms/loading/BaseDialog$1;->this$0:Lcom/mtxny/ibms/loading/BaseDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/mtxny/ibms/loading/BaseDialog$1;->this$0:Lcom/mtxny/ibms/loading/BaseDialog;

    invoke-static {v0}, Lcom/mtxny/ibms/loading/BaseDialog;->access$000(Lcom/mtxny/ibms/loading/BaseDialog;)Lcom/mtxny/ibms/loading/ActivityLifecycleCallbacksHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/loading/ActivityLifecycleCallbacksHelper;->detach()V

    .line 55
    iget-object v0, p0, Lcom/mtxny/ibms/loading/BaseDialog$1;->this$0:Lcom/mtxny/ibms/loading/BaseDialog;

    iget-object v0, v0, Lcom/mtxny/ibms/loading/BaseDialog;->mOnDismissListener:Landroid/content/DialogInterface$OnDismissListener;

    if-eqz v0, :cond_0

    .line 56
    iget-object v0, p0, Lcom/mtxny/ibms/loading/BaseDialog$1;->this$0:Lcom/mtxny/ibms/loading/BaseDialog;

    iget-object v0, v0, Lcom/mtxny/ibms/loading/BaseDialog;->mOnDismissListener:Landroid/content/DialogInterface$OnDismissListener;

    invoke-interface {v0, p1}, Landroid/content/DialogInterface$OnDismissListener;->onDismiss(Landroid/content/DialogInterface;)V

    .line 59
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/loading/BaseDialog$1;->this$0:Lcom/mtxny/ibms/loading/BaseDialog;

    invoke-virtual {p1}, Lcom/mtxny/ibms/loading/BaseDialog;->getOwnerActivity()Landroid/app/Activity;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 60
    iget-object p1, p0, Lcom/mtxny/ibms/loading/BaseDialog$1;->this$0:Lcom/mtxny/ibms/loading/BaseDialog;

    invoke-virtual {p1}, Lcom/mtxny/ibms/loading/BaseDialog;->getOwnerActivity()Landroid/app/Activity;

    move-result-object p1

    const v0, 0x1020002

    invoke-virtual {p1, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 62
    iget-object v0, p0, Lcom/mtxny/ibms/loading/BaseDialog$1;->this$0:Lcom/mtxny/ibms/loading/BaseDialog;

    invoke-virtual {p1, v0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    :cond_1
    return-void
.end method

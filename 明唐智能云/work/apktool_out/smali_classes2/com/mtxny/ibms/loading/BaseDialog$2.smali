.class Lcom/mtxny/ibms/loading/BaseDialog$2;
.super Ljava/lang/Object;
.source "BaseDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/loading/BaseDialog;->show(Landroid/content/DialogInterface$OnClickListener;)V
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

    .line 175
    iput-object p1, p0, Lcom/mtxny/ibms/loading/BaseDialog$2;->this$0:Lcom/mtxny/ibms/loading/BaseDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 3

    .line 178
    iget-object v0, p0, Lcom/mtxny/ibms/loading/BaseDialog$2;->this$0:Lcom/mtxny/ibms/loading/BaseDialog;

    iget-object v0, v0, Lcom/mtxny/ibms/loading/BaseDialog;->mOnClickListener:Landroid/content/DialogInterface$OnClickListener;

    if-eqz v0, :cond_1

    .line 179
    iget-object v0, p0, Lcom/mtxny/ibms/loading/BaseDialog$2;->this$0:Lcom/mtxny/ibms/loading/BaseDialog;

    iget-object v0, v0, Lcom/mtxny/ibms/loading/BaseDialog;->mOnClickListener:Landroid/content/DialogInterface$OnClickListener;

    instance-of v0, v0, Lcom/mtxny/ibms/loading/BaseDialog$OnClickListener;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 180
    iget-object v0, p0, Lcom/mtxny/ibms/loading/BaseDialog$2;->this$0:Lcom/mtxny/ibms/loading/BaseDialog;

    iget-object v0, v0, Lcom/mtxny/ibms/loading/BaseDialog;->mOnClickListener:Landroid/content/DialogInterface$OnClickListener;

    check-cast v0, Lcom/mtxny/ibms/loading/BaseDialog$OnClickListener;

    const-string v2, ""

    invoke-interface {v0, p1, v1, v2}, Lcom/mtxny/ibms/loading/BaseDialog$OnClickListener;->onClick(Landroid/content/DialogInterface;ILjava/lang/Object;)V

    goto :goto_0

    .line 182
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/loading/BaseDialog$2;->this$0:Lcom/mtxny/ibms/loading/BaseDialog;

    iget-object v0, v0, Lcom/mtxny/ibms/loading/BaseDialog;->mOnClickListener:Landroid/content/DialogInterface$OnClickListener;

    invoke-interface {v0, p1, v1}, Landroid/content/DialogInterface$OnClickListener;->onClick(Landroid/content/DialogInterface;I)V

    :cond_1
    :goto_0
    return-void
.end method

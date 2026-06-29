.class Lcom/mtxny/ibms/util/SimpleDialogUtil$1;
.super Ljava/lang/Object;
.source "SimpleDialogUtil.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/util/SimpleDialogUtil;->showBaseDialog(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;Lcom/mtxny/ibms/util/SimpleDialogUtil$OnDialogListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$dlg:Landroid/app/AlertDialog;

.field final synthetic val$onDialogListener:Lcom/mtxny/ibms/util/SimpleDialogUtil$OnDialogListener;

.field final synthetic val$tag:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/AlertDialog;Lcom/mtxny/ibms/util/SimpleDialogUtil$OnDialogListener;Ljava/lang/String;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/mtxny/ibms/util/SimpleDialogUtil$1;->val$dlg:Landroid/app/AlertDialog;

    iput-object p2, p0, Lcom/mtxny/ibms/util/SimpleDialogUtil$1;->val$onDialogListener:Lcom/mtxny/ibms/util/SimpleDialogUtil$OnDialogListener;

    iput-object p3, p0, Lcom/mtxny/ibms/util/SimpleDialogUtil$1;->val$tag:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 68
    iget-object p1, p0, Lcom/mtxny/ibms/util/SimpleDialogUtil$1;->val$dlg:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 69
    iget-object p1, p0, Lcom/mtxny/ibms/util/SimpleDialogUtil$1;->val$onDialogListener:Lcom/mtxny/ibms/util/SimpleDialogUtil$OnDialogListener;

    if-eqz p1, :cond_0

    .line 70
    iget-object v0, p0, Lcom/mtxny/ibms/util/SimpleDialogUtil$1;->val$tag:Ljava/lang/String;

    invoke-interface {p1, v0}, Lcom/mtxny/ibms/util/SimpleDialogUtil$OnDialogListener;->onConfirm(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

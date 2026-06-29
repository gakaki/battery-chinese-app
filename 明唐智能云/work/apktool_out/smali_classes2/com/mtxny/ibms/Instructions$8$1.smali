.class Lcom/mtxny/ibms/Instructions$8$1;
.super Ljava/lang/Object;
.source "Instructions.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/Instructions$8;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mtxny/ibms/Instructions$8;

.field final synthetic val$alertDialog:Landroid/app/AlertDialog;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/Instructions$8;Landroid/app/AlertDialog;)V
    .locals 0

    .line 169
    iput-object p1, p0, Lcom/mtxny/ibms/Instructions$8$1;->this$1:Lcom/mtxny/ibms/Instructions$8;

    iput-object p2, p0, Lcom/mtxny/ibms/Instructions$8$1;->val$alertDialog:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 173
    iget-object p1, p0, Lcom/mtxny/ibms/Instructions$8$1;->val$alertDialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->cancel()V

    return-void
.end method

.class Lcom/mtxny/ibms/BMSBottomFragment3$3$1;
.super Ljava/lang/Object;
.source "BMSBottomFragment3.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/BMSBottomFragment3$3;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mtxny/ibms/BMSBottomFragment3$3;

.field final synthetic val$alertDialog:Landroid/app/AlertDialog;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/BMSBottomFragment3$3;Landroid/app/AlertDialog;)V
    .locals 0

    .line 92
    iput-object p1, p0, Lcom/mtxny/ibms/BMSBottomFragment3$3$1;->this$1:Lcom/mtxny/ibms/BMSBottomFragment3$3;

    iput-object p2, p0, Lcom/mtxny/ibms/BMSBottomFragment3$3$1;->val$alertDialog:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 96
    iget-object p1, p0, Lcom/mtxny/ibms/BMSBottomFragment3$3$1;->val$alertDialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->cancel()V

    return-void
.end method

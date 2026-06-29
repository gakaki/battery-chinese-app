.class Lcom/mtxny/ibms/HomeBottom$5;
.super Ljava/lang/Object;
.source "HomeBottom.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottom;->showUpdateDialog(Lcom/mtxny/ibms/bean/VersionBean;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/HomeBottom;

.field final synthetic val$bean:Lcom/mtxny/ibms/bean/VersionBean;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/HomeBottom;Lcom/mtxny/ibms/bean/VersionBean;)V
    .locals 0

    .line 588
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottom$5;->this$0:Lcom/mtxny/ibms/HomeBottom;

    iput-object p2, p0, Lcom/mtxny/ibms/HomeBottom$5;->val$bean:Lcom/mtxny/ibms/bean/VersionBean;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 591
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottom$5;->this$0:Lcom/mtxny/ibms/HomeBottom;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottom;->access$1000(Lcom/mtxny/ibms/HomeBottom;)Lcom/mtxny/ibms/widget/IosDialog;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/widget/IosDialog;->dismiss()V

    .line 592
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottom$5;->this$0:Lcom/mtxny/ibms/HomeBottom;

    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom$5;->val$bean:Lcom/mtxny/ibms/bean/VersionBean;

    invoke-static {p1, v0}, Lcom/mtxny/ibms/HomeBottom;->access$1100(Lcom/mtxny/ibms/HomeBottom;Lcom/mtxny/ibms/bean/VersionBean;)V

    return-void
.end method

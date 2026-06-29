.class Lcom/mtxny/ibms/HomeBottomFragment1$15;
.super Ljava/lang/Object;
.source "HomeBottomFragment1.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment1;->showBannerContent()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

.field final synthetic val$mDialog:Lcom/mtxny/ibms/widget/IosDialog;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment1;Lcom/mtxny/ibms/widget/IosDialog;)V
    .locals 0

    .line 1599
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$15;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    iput-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment1$15;->val$mDialog:Lcom/mtxny/ibms/widget/IosDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 1602
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$15;->val$mDialog:Lcom/mtxny/ibms/widget/IosDialog;

    invoke-virtual {p1}, Lcom/mtxny/ibms/widget/IosDialog;->dismiss()V

    return-void
.end method

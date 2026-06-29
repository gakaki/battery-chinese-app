.class Lcom/mtxny/ibms/HomeBottomFragment1$17;
.super Ljava/lang/Object;
.source "HomeBottomFragment1.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment1;->showBindPhoneDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/HomeBottomFragment1;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment1;)V
    .locals 0

    .line 1641
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 1644
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$1400(Lcom/mtxny/ibms/HomeBottomFragment1;)Lcom/mtxny/ibms/widget/IosDialog;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/widget/IosDialog;->dismiss()V

    return-void
.end method

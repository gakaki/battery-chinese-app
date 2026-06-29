.class public Lcom/mtxny/ibms/MileageStatistics_ViewBinding;
.super Ljava/lang/Object;
.source "MileageStatistics_ViewBinding.java"

# interfaces
.implements Lbutterknife/Unbinder;


# instance fields
.field private target:Lcom/mtxny/ibms/MileageStatistics;


# direct methods
.method public constructor <init>(Lcom/mtxny/ibms/MileageStatistics;)V
    .locals 1

    .line 19
    invoke-virtual {p1}, Lcom/mtxny/ibms/MileageStatistics;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/mtxny/ibms/MileageStatistics_ViewBinding;-><init>(Lcom/mtxny/ibms/MileageStatistics;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lcom/mtxny/ibms/MileageStatistics;Landroid/view/View;)V
    .locals 3

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/mtxny/ibms/MileageStatistics_ViewBinding;->target:Lcom/mtxny/ibms/MileageStatistics;

    .line 26
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f0902ac

    const-string v2, "field \'totalTextView\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/mtxny/ibms/MileageStatistics;->totalTextView:Landroid/widget/TextView;

    .line 27
    const-class v0, Landroid/widget/FrameLayout;

    const v1, 0x7f090114

    const-string v2, "field \'flBack\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/widget/FrameLayout;

    iput-object p2, p1, Lcom/mtxny/ibms/MileageStatistics;->flBack:Landroid/widget/FrameLayout;

    return-void
.end method


# virtual methods
.method public unbind()V
    .locals 2

    .line 33
    iget-object v0, p0, Lcom/mtxny/ibms/MileageStatistics_ViewBinding;->target:Lcom/mtxny/ibms/MileageStatistics;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 35
    iput-object v1, p0, Lcom/mtxny/ibms/MileageStatistics_ViewBinding;->target:Lcom/mtxny/ibms/MileageStatistics;

    .line 37
    iput-object v1, v0, Lcom/mtxny/ibms/MileageStatistics;->totalTextView:Landroid/widget/TextView;

    .line 38
    iput-object v1, v0, Lcom/mtxny/ibms/MileageStatistics;->flBack:Landroid/widget/FrameLayout;

    return-void

    .line 34
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bindings already cleared."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

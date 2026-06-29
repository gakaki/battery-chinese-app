.class public Lcom/mtxny/ibms/Repair_details_ViewBinding;
.super Ljava/lang/Object;
.source "Repair_details_ViewBinding.java"

# interfaces
.implements Lbutterknife/Unbinder;


# instance fields
.field private target:Lcom/mtxny/ibms/Repair_details;


# direct methods
.method public constructor <init>(Lcom/mtxny/ibms/Repair_details;)V
    .locals 1

    .line 19
    invoke-virtual {p1}, Lcom/mtxny/ibms/Repair_details;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/mtxny/ibms/Repair_details_ViewBinding;-><init>(Lcom/mtxny/ibms/Repair_details;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Lcom/mtxny/ibms/Repair_details;Landroid/view/View;)V
    .locals 3

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/mtxny/ibms/Repair_details_ViewBinding;->target:Lcom/mtxny/ibms/Repair_details;

    .line 26
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090328

    const-string v2, "field \'tvDeviceNo\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/mtxny/ibms/Repair_details;->tvDeviceNo:Landroid/widget/TextView;

    .line 27
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f09032c

    const-string v2, "field \'tvIMEI\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/mtxny/ibms/Repair_details;->tvIMEI:Landroid/widget/TextView;

    .line 28
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090331

    const-string v2, "field \'tvStatus\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/mtxny/ibms/Repair_details;->tvStatus:Landroid/widget/TextView;

    .line 29
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090334

    const-string v2, "field \'tvType\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/mtxny/ibms/Repair_details;->tvType:Landroid/widget/TextView;

    .line 30
    const-class v0, Landroid/widget/TextView;

    const v1, 0x7f090325

    const-string v2, "field \'tvConent\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/mtxny/ibms/Repair_details;->tvConent:Landroid/widget/TextView;

    .line 31
    const-class v0, Landroid/widget/LinearLayout;

    const v1, 0x7f0901a7

    const-string v2, "field \'llImages\'"

    invoke-static {p2, v1, v2, v0}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout;

    iput-object p2, p1, Lcom/mtxny/ibms/Repair_details;->llImages:Landroid/widget/LinearLayout;

    return-void
.end method


# virtual methods
.method public unbind()V
    .locals 2

    .line 37
    iget-object v0, p0, Lcom/mtxny/ibms/Repair_details_ViewBinding;->target:Lcom/mtxny/ibms/Repair_details;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 39
    iput-object v1, p0, Lcom/mtxny/ibms/Repair_details_ViewBinding;->target:Lcom/mtxny/ibms/Repair_details;

    .line 41
    iput-object v1, v0, Lcom/mtxny/ibms/Repair_details;->tvDeviceNo:Landroid/widget/TextView;

    .line 42
    iput-object v1, v0, Lcom/mtxny/ibms/Repair_details;->tvIMEI:Landroid/widget/TextView;

    .line 43
    iput-object v1, v0, Lcom/mtxny/ibms/Repair_details;->tvStatus:Landroid/widget/TextView;

    .line 44
    iput-object v1, v0, Lcom/mtxny/ibms/Repair_details;->tvType:Landroid/widget/TextView;

    .line 45
    iput-object v1, v0, Lcom/mtxny/ibms/Repair_details;->tvConent:Landroid/widget/TextView;

    .line 46
    iput-object v1, v0, Lcom/mtxny/ibms/Repair_details;->llImages:Landroid/widget/LinearLayout;

    return-void

    .line 38
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bindings already cleared."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

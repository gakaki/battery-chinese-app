.class public Lcom/mtxny/ibms/EquipmentOrder;
.super Lcom/mtxny/ibms/base/BaseAct;
.source "EquipmentOrder.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Lcom/mtxny/ibms/base/BaseAct;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 14
    invoke-super {p0, p1}, Lcom/mtxny/ibms/base/BaseAct;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0040

    .line 15
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/EquipmentOrder;->setContentView(I)V

    const p1, 0x7f09009a

    .line 18
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/EquipmentOrder;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 19
    new-instance v0, Lcom/mtxny/ibms/EquipmentOrder$1;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/EquipmentOrder$1;-><init>(Lcom/mtxny/ibms/EquipmentOrder;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090114

    .line 33
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/EquipmentOrder;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/mtxny/ibms/EquipmentOrder$2;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/EquipmentOrder$2;-><init>(Lcom/mtxny/ibms/EquipmentOrder;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

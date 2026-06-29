.class public Lcom/mtxny/ibms/DeviceDetails;
.super Lcom/mtxny/ibms/base/BaseAct;
.source "DeviceDetails.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Lcom/mtxny/ibms/base/BaseAct;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 20
    invoke-super {p0, p1}, Lcom/mtxny/ibms/base/BaseAct;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0039

    .line 21
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/DeviceDetails;->setContentView(I)V

    const p1, 0x7f090099

    .line 23
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/DeviceDetails;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 24
    new-instance v0, Lcom/mtxny/ibms/DeviceDetails$1;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/DeviceDetails$1;-><init>(Lcom/mtxny/ibms/DeviceDetails;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090114

    .line 34
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/DeviceDetails;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/mtxny/ibms/DeviceDetails$2;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/DeviceDetails$2;-><init>(Lcom/mtxny/ibms/DeviceDetails;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f09013f

    .line 41
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/DeviceDetails;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 42
    new-instance v0, Lcom/mtxny/ibms/DeviceDetails$3;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/DeviceDetails$3;-><init>(Lcom/mtxny/ibms/DeviceDetails;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

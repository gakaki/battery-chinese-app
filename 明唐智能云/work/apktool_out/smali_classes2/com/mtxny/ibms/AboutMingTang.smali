.class public Lcom/mtxny/ibms/AboutMingTang;
.super Lcom/mtxny/ibms/base/BaseAct;
.source "AboutMingTang.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Lcom/mtxny/ibms/base/BaseAct;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 16
    invoke-super {p0, p1}, Lcom/mtxny/ibms/base/BaseAct;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c001c

    .line 17
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/AboutMingTang;->setContentView(I)V

    .line 19
    invoke-virtual {p0, p0}, Lcom/mtxny/ibms/AboutMingTang;->addActivity(Landroid/app/Activity;)V

    const p1, 0x7f0900a2

    .line 20
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/AboutMingTang;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 21
    new-instance v0, Lcom/mtxny/ibms/AboutMingTang$1;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/AboutMingTang$1;-><init>(Lcom/mtxny/ibms/AboutMingTang;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090114

    .line 27
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/AboutMingTang;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/mtxny/ibms/AboutMingTang$2;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/AboutMingTang$2;-><init>(Lcom/mtxny/ibms/AboutMingTang;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

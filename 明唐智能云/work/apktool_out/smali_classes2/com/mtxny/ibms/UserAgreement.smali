.class public Lcom/mtxny/ibms/UserAgreement;
.super Lcom/mtxny/ibms/base/BaseAct;
.source "UserAgreement.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Lcom/mtxny/ibms/base/BaseAct;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 16
    invoke-super {p0, p1}, Lcom/mtxny/ibms/base/BaseAct;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c00a0

    .line 17
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/UserAgreement;->setContentView(I)V

    .line 18
    invoke-virtual {p0, p0}, Lcom/mtxny/ibms/UserAgreement;->addActivity(Landroid/app/Activity;)V

    const p1, 0x7f0900a3

    .line 20
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/UserAgreement;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 21
    new-instance v0, Lcom/mtxny/ibms/UserAgreement$1;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/UserAgreement$1;-><init>(Lcom/mtxny/ibms/UserAgreement;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090114

    .line 28
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/UserAgreement;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/mtxny/ibms/UserAgreement$2;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/UserAgreement$2;-><init>(Lcom/mtxny/ibms/UserAgreement;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090220

    .line 35
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/UserAgreement;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    .line 36
    new-instance v0, Lcom/mtxny/ibms/UserAgreement$3;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/UserAgreement$3;-><init>(Lcom/mtxny/ibms/UserAgreement;)V

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090221

    .line 47
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/UserAgreement;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    .line 48
    new-instance v0, Lcom/mtxny/ibms/UserAgreement$4;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/UserAgreement$4;-><init>(Lcom/mtxny/ibms/UserAgreement;)V

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

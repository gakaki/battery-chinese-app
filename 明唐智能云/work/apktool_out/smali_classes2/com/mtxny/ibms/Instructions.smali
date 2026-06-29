.class public Lcom/mtxny/ibms/Instructions;
.super Lcom/mtxny/ibms/base/BaseAct;
.source "Instructions.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Lcom/mtxny/ibms/base/BaseAct;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 22
    invoke-super {p0, p1}, Lcom/mtxny/ibms/base/BaseAct;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c004d

    .line 23
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Instructions;->setContentView(I)V

    .line 24
    invoke-virtual {p0, p0}, Lcom/mtxny/ibms/Instructions;->addActivity(Landroid/app/Activity;)V

    const p1, 0x7f090094

    .line 26
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Instructions;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 27
    new-instance v0, Lcom/mtxny/ibms/Instructions$1;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/Instructions$1;-><init>(Lcom/mtxny/ibms/Instructions;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f09021a

    .line 36
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Instructions;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 37
    new-instance v0, Lcom/mtxny/ibms/Instructions$2;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/Instructions$2;-><init>(Lcom/mtxny/ibms/Instructions;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090154

    .line 49
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Instructions;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 50
    new-instance v0, Lcom/mtxny/ibms/Instructions$3;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/Instructions$3;-><init>(Lcom/mtxny/ibms/Instructions;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090155

    .line 72
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Instructions;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 73
    new-instance v0, Lcom/mtxny/ibms/Instructions$4;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/Instructions$4;-><init>(Lcom/mtxny/ibms/Instructions;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090156

    .line 94
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Instructions;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 95
    new-instance v0, Lcom/mtxny/ibms/Instructions$5;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/Instructions$5;-><init>(Lcom/mtxny/ibms/Instructions;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090157

    .line 116
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Instructions;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 117
    new-instance v0, Lcom/mtxny/ibms/Instructions$6;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/Instructions$6;-><init>(Lcom/mtxny/ibms/Instructions;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090158

    .line 138
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Instructions;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 139
    new-instance v0, Lcom/mtxny/ibms/Instructions$7;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/Instructions$7;-><init>(Lcom/mtxny/ibms/Instructions;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090159

    .line 160
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Instructions;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 161
    new-instance v0, Lcom/mtxny/ibms/Instructions$8;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/Instructions$8;-><init>(Lcom/mtxny/ibms/Instructions;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

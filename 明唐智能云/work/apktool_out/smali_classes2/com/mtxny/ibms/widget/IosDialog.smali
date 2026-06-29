.class public Lcom/mtxny/ibms/widget/IosDialog;
.super Landroid/app/Dialog;
.source "IosDialog.java"


# instance fields
.field private button_cancel:Landroid/widget/Button;

.field private button_confirm:Landroid/widget/Button;

.field private layout_title:Landroid/widget/RelativeLayout;

.field private tv:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 1

    .line 27
    invoke-direct {p0, p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 29
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const p2, 0x7f0c004e

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f090307

    .line 30
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/mtxny/ibms/widget/IosDialog;->tv:Landroid/widget/TextView;

    const p2, 0x7f0900b4

    .line 31
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/mtxny/ibms/widget/IosDialog;->button_cancel:Landroid/widget/Button;

    const p2, 0x7f0900b7

    .line 32
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/mtxny/ibms/widget/IosDialog;->button_confirm:Landroid/widget/Button;

    const p2, 0x7f090194

    .line 33
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/RelativeLayout;

    iput-object p2, p0, Lcom/mtxny/ibms/widget/IosDialog;->layout_title:Landroid/widget/RelativeLayout;

    .line 36
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/widget/IosDialog;->setContentView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public getLayout_title()Landroid/widget/RelativeLayout;
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/mtxny/ibms/widget/IosDialog;->layout_title:Landroid/widget/RelativeLayout;

    return-object v0
.end method

.method public getTextView()Landroid/widget/TextView;
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/mtxny/ibms/widget/IosDialog;->tv:Landroid/widget/TextView;

    return-object v0
.end method

.method public setButton_cancel(Ljava/lang/String;)V
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/mtxny/ibms/widget/IosDialog;->button_cancel:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setButton_confirm(Ljava/lang/String;)V
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/mtxny/ibms/widget/IosDialog;->button_confirm:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setOnCancelListener(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/mtxny/ibms/widget/IosDialog;->button_cancel:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setOnConfirmListener(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/mtxny/ibms/widget/IosDialog;->button_confirm:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setTv(Ljava/lang/String;)V
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/mtxny/ibms/widget/IosDialog;->tv:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

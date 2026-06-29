.class public Lcom/mtxny/ibms/PictureSelectorDialog;
.super Lcom/kevin/dialog/BaseDialog;
.source "PictureSelectorDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/PictureSelectorDialog$OnSelectedListener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "SelectPictureDialog"


# instance fields
.field private cancelBtn:Landroid/widget/Button;

.field private mOnSelectedListener:Lcom/mtxny/ibms/PictureSelectorDialog$OnSelectedListener;

.field private pickPictureBtn:Landroid/widget/Button;

.field private takePhotoBtn:Landroid/widget/Button;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Lcom/kevin/dialog/BaseDialog;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/mtxny/ibms/PictureSelectorDialog;
    .locals 3

    .line 32
    new-instance v0, Lcom/mtxny/ibms/PictureSelectorDialog;

    invoke-direct {v0}, Lcom/mtxny/ibms/PictureSelectorDialog;-><init>()V

    const/4 v1, 0x0

    .line 34
    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/PictureSelectorDialog;->canceledBack(Z)Lcom/kevin/dialog/BaseDialog;

    move-result-object v2

    .line 36
    invoke-virtual {v2, v1}, Lcom/kevin/dialog/BaseDialog;->canceledOnTouchOutside(Z)Lcom/kevin/dialog/BaseDialog;

    move-result-object v1

    const/16 v2, 0x50

    .line 38
    invoke-virtual {v1, v2}, Lcom/kevin/dialog/BaseDialog;->gravity(I)Lcom/kevin/dialog/BaseDialog;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    .line 40
    invoke-virtual {v1, v2}, Lcom/kevin/dialog/BaseDialog;->width(F)Lcom/kevin/dialog/BaseDialog;

    move-result-object v1

    const/4 v2, 0x1

    .line 42
    invoke-virtual {v1, v2}, Lcom/kevin/dialog/BaseDialog;->dimEnabled(Z)Lcom/kevin/dialog/BaseDialog;

    move-result-object v1

    const v2, 0x1030056

    .line 44
    invoke-virtual {v1, v2}, Lcom/kevin/dialog/BaseDialog;->animations(I)Lcom/kevin/dialog/BaseDialog;

    return-object v0
.end method


# virtual methods
.method public createView(Landroid/content/Context;Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    const p1, 0x7f0c0055

    const/4 v0, 0x0

    .line 50
    invoke-virtual {p2, p1, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 68
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 70
    :pswitch_0
    iget-object v0, p0, Lcom/mtxny/ibms/PictureSelectorDialog;->mOnSelectedListener:Lcom/mtxny/ibms/PictureSelectorDialog$OnSelectedListener;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 71
    invoke-interface {v0, p1, v1}, Lcom/mtxny/ibms/PictureSelectorDialog$OnSelectedListener;->OnSelected(Landroid/view/View;I)V

    goto :goto_0

    .line 75
    :pswitch_1
    iget-object v0, p0, Lcom/mtxny/ibms/PictureSelectorDialog;->mOnSelectedListener:Lcom/mtxny/ibms/PictureSelectorDialog$OnSelectedListener;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 76
    invoke-interface {v0, p1, v1}, Lcom/mtxny/ibms/PictureSelectorDialog$OnSelectedListener;->OnSelected(Landroid/view/View;I)V

    goto :goto_0

    .line 80
    :pswitch_2
    iget-object v0, p0, Lcom/mtxny/ibms/PictureSelectorDialog;->mOnSelectedListener:Lcom/mtxny/ibms/PictureSelectorDialog$OnSelectedListener;

    if-eqz v0, :cond_0

    const/4 v1, 0x2

    .line 81
    invoke-interface {v0, p1, v1}, Lcom/mtxny/ibms/PictureSelectorDialog$OnSelectedListener;->OnSelected(Landroid/view/View;I)V

    :cond_0
    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x7f090202
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 0

    const p2, 0x7f090204

    .line 55
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/mtxny/ibms/PictureSelectorDialog;->takePhotoBtn:Landroid/widget/Button;

    const p2, 0x7f090203

    .line 56
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Lcom/mtxny/ibms/PictureSelectorDialog;->pickPictureBtn:Landroid/widget/Button;

    const p2, 0x7f090202

    .line 57
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/mtxny/ibms/PictureSelectorDialog;->cancelBtn:Landroid/widget/Button;

    .line 59
    iget-object p1, p0, Lcom/mtxny/ibms/PictureSelectorDialog;->takePhotoBtn:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 60
    iget-object p1, p0, Lcom/mtxny/ibms/PictureSelectorDialog;->pickPictureBtn:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 61
    iget-object p1, p0, Lcom/mtxny/ibms/PictureSelectorDialog;->cancelBtn:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setOnSelectedListener(Lcom/mtxny/ibms/PictureSelectorDialog$OnSelectedListener;)V
    .locals 0

    .line 105
    iput-object p1, p0, Lcom/mtxny/ibms/PictureSelectorDialog;->mOnSelectedListener:Lcom/mtxny/ibms/PictureSelectorDialog$OnSelectedListener;

    return-void
.end method

.method public show(Landroidx/fragment/app/Fragment;)V
    .locals 1

    .line 96
    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p1

    const-string v0, "SelectPictureDialog"

    invoke-super {p0, p1, v0}, Lcom/kevin/dialog/BaseDialog;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    return-void
.end method

.method public show(Landroidx/fragment/app/FragmentActivity;)V
    .locals 1

    .line 92
    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p1

    const-string v0, "SelectPictureDialog"

    invoke-super {p0, p1, v0}, Lcom/kevin/dialog/BaseDialog;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    return-void
.end method

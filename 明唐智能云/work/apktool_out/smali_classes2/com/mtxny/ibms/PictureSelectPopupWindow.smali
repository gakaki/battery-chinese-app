.class public Lcom/mtxny/ibms/PictureSelectPopupWindow;
.super Landroid/widget/PopupWindow;
.source "PictureSelectPopupWindow.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/PictureSelectPopupWindow$OnSelectedListener;
    }
.end annotation


# instance fields
.field private cancelBtn:Landroid/widget/Button;

.field private mMenuView:Landroid/view/View;

.field private mOnSelectedListener:Lcom/mtxny/ibms/PictureSelectPopupWindow$OnSelectedListener;

.field private pickPictureBtn:Landroid/widget/Button;

.field private popupWindow:Landroid/widget/PopupWindow;

.field private takePhotoBtn:Landroid/widget/Button;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 23
    invoke-direct {p0, p1}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;)V

    const-string v0, "layout_inflater"

    .line 24
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/LayoutInflater;

    const v0, 0x7f0c0055

    const/4 v1, 0x0

    .line 25
    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/PictureSelectPopupWindow;->mMenuView:Landroid/view/View;

    const v0, 0x7f090204

    .line 26
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/mtxny/ibms/PictureSelectPopupWindow;->takePhotoBtn:Landroid/widget/Button;

    .line 27
    iget-object p1, p0, Lcom/mtxny/ibms/PictureSelectPopupWindow;->mMenuView:Landroid/view/View;

    const v0, 0x7f090203

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/mtxny/ibms/PictureSelectPopupWindow;->pickPictureBtn:Landroid/widget/Button;

    .line 28
    iget-object p1, p0, Lcom/mtxny/ibms/PictureSelectPopupWindow;->mMenuView:Landroid/view/View;

    const v0, 0x7f090202

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/mtxny/ibms/PictureSelectPopupWindow;->cancelBtn:Landroid/widget/Button;

    .line 30
    iget-object p1, p0, Lcom/mtxny/ibms/PictureSelectPopupWindow;->takePhotoBtn:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 31
    iget-object p1, p0, Lcom/mtxny/ibms/PictureSelectPopupWindow;->pickPictureBtn:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 32
    iget-object p1, p0, Lcom/mtxny/ibms/PictureSelectPopupWindow;->cancelBtn:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public dismissPopupWindow()V
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/mtxny/ibms/PictureSelectPopupWindow;->popupWindow:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 56
    iget-object v0, p0, Lcom/mtxny/ibms/PictureSelectPopupWindow;->popupWindow:Landroid/widget/PopupWindow;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    const/4 v0, 0x0

    .line 57
    iput-object v0, p0, Lcom/mtxny/ibms/PictureSelectPopupWindow;->popupWindow:Landroid/widget/PopupWindow;

    :cond_0
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 63
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 65
    :pswitch_0
    iget-object v0, p0, Lcom/mtxny/ibms/PictureSelectPopupWindow;->mOnSelectedListener:Lcom/mtxny/ibms/PictureSelectPopupWindow$OnSelectedListener;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 66
    invoke-interface {v0, p1, v1}, Lcom/mtxny/ibms/PictureSelectPopupWindow$OnSelectedListener;->OnSelected(Landroid/view/View;I)V

    goto :goto_0

    .line 70
    :pswitch_1
    iget-object v0, p0, Lcom/mtxny/ibms/PictureSelectPopupWindow;->mOnSelectedListener:Lcom/mtxny/ibms/PictureSelectPopupWindow$OnSelectedListener;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 71
    invoke-interface {v0, p1, v1}, Lcom/mtxny/ibms/PictureSelectPopupWindow$OnSelectedListener;->OnSelected(Landroid/view/View;I)V

    goto :goto_0

    .line 75
    :pswitch_2
    iget-object v0, p0, Lcom/mtxny/ibms/PictureSelectPopupWindow;->mOnSelectedListener:Lcom/mtxny/ibms/PictureSelectPopupWindow$OnSelectedListener;

    if-eqz v0, :cond_0

    const/4 v1, 0x2

    .line 76
    invoke-interface {v0, p1, v1}, Lcom/mtxny/ibms/PictureSelectPopupWindow$OnSelectedListener;->OnSelected(Landroid/view/View;I)V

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

.method public setOnSelectedListener(Lcom/mtxny/ibms/PictureSelectPopupWindow$OnSelectedListener;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lcom/mtxny/ibms/PictureSelectPopupWindow;->mOnSelectedListener:Lcom/mtxny/ibms/PictureSelectPopupWindow$OnSelectedListener;

    return-void
.end method

.method public showPopupWindow(Landroid/app/Activity;)V
    .locals 4

    .line 41
    new-instance v0, Landroid/widget/PopupWindow;

    iget-object v1, p0, Lcom/mtxny/ibms/PictureSelectPopupWindow;->mMenuView:Landroid/view/View;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v0, v1, v2, v3}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;II)V

    iput-object v0, p0, Lcom/mtxny/ibms/PictureSelectPopupWindow;->popupWindow:Landroid/widget/PopupWindow;

    .line 44
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 45
    iget-object v0, p0, Lcom/mtxny/ibms/PictureSelectPopupWindow;->popupWindow:Landroid/widget/PopupWindow;

    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    const/16 v1, 0x51

    invoke-virtual {v0, p1, v1, v2, v2}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    .line 46
    iget-object p1, p0, Lcom/mtxny/ibms/PictureSelectPopupWindow;->popupWindow:Landroid/widget/PopupWindow;

    const v0, 0x1030056

    invoke-virtual {p1, v0}, Landroid/widget/PopupWindow;->setAnimationStyle(I)V

    .line 47
    iget-object p1, p0, Lcom/mtxny/ibms/PictureSelectPopupWindow;->popupWindow:Landroid/widget/PopupWindow;

    invoke-virtual {p1, v2}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    .line 48
    iget-object p1, p0, Lcom/mtxny/ibms/PictureSelectPopupWindow;->popupWindow:Landroid/widget/PopupWindow;

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->update()V

    return-void
.end method

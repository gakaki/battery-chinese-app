.class public abstract Lcom/mtxny/ibms/PictureSelectorFragment;
.super Landroidx/fragment/app/Fragment;
.source "PictureSelectorFragment.java"

# interfaces
.implements Lcom/mtxny/ibms/PictureSelectorDialog$OnSelectedListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/PictureSelectorFragment$OnPictureSelectedListener;
    }
.end annotation


# static fields
.field private static final CAMERA_REQUEST_CODE:I = 0x1

.field private static final GALLERY_REQUEST_CODE:I = 0x0

.field private static final REQUEST_STORAGE_READ_ACCESS_PERMISSION:I = 0x65

.field private static final REQUEST_STORAGE_WRITE_ACCESS_PERMISSION:I = 0x66


# instance fields
.field private mDestination:Landroid/net/Uri;

.field private mOnPictureSelectedListener:Lcom/mtxny/ibms/PictureSelectorFragment$OnPictureSelectedListener;

.field private mSelectPictureDialog:Lcom/mtxny/ibms/PictureSelectorDialog;

.field private mTempPhotoPath:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method

.method private deleteTempPhotoFile()V
    .locals 2

    .line 253
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/mtxny/ibms/PictureSelectorFragment;->mTempPhotoPath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 254
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 255
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :cond_0
    return-void
.end method

.method private handleCropError(Landroid/content/Intent;)V
    .locals 2

    .line 240
    invoke-direct {p0}, Lcom/mtxny/ibms/PictureSelectorFragment;->deleteTempPhotoFile()V

    .line 241
    invoke-static {p1}, Lcom/yalantis/ucrop/UCrop;->getError(Landroid/content/Intent;)Ljava/lang/Throwable;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 243
    invoke-virtual {p0}, Lcom/mtxny/ibms/PictureSelectorFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 245
    :cond_0
    invoke-virtual {p0}, Lcom/mtxny/ibms/PictureSelectorFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    const/4 v0, 0x0

    const-string v1, "\u65e0\u6cd5\u526a\u5207\u9009\u62e9\u56fe\u7247"

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method

.method private handleCropResult(Landroid/content/Intent;)V
    .locals 2

    .line 217
    invoke-direct {p0}, Lcom/mtxny/ibms/PictureSelectorFragment;->deleteTempPhotoFile()V

    .line 218
    invoke-static {p1}, Lcom/yalantis/ucrop/UCrop;->getOutput(Landroid/content/Intent;)Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 219
    iget-object v0, p0, Lcom/mtxny/ibms/PictureSelectorFragment;->mOnPictureSelectedListener:Lcom/mtxny/ibms/PictureSelectorFragment$OnPictureSelectedListener;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 222
    :try_start_0
    invoke-virtual {p0}, Lcom/mtxny/ibms/PictureSelectorFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-static {v1, p1}, Landroid/provider/MediaStore$Images$Media;->getBitmap(Landroid/content/ContentResolver;Landroid/net/Uri;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 226
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception v1

    .line 224
    invoke-virtual {v1}, Ljava/io/FileNotFoundException;->printStackTrace()V

    .line 228
    :goto_0
    iget-object v1, p0, Lcom/mtxny/ibms/PictureSelectorFragment;->mOnPictureSelectedListener:Lcom/mtxny/ibms/PictureSelectorFragment$OnPictureSelectedListener;

    invoke-interface {v1, p1, v0}, Lcom/mtxny/ibms/PictureSelectorFragment$OnPictureSelectedListener;->onPictureSelected(Landroid/net/Uri;Landroid/graphics/Bitmap;)V

    goto :goto_1

    .line 230
    :cond_0
    invoke-virtual {p0}, Lcom/mtxny/ibms/PictureSelectorFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    const/4 v0, 0x0

    const-string v1, "\u65e0\u6cd5\u526a\u5207\u9009\u62e9\u56fe\u7247"

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_1
    return-void
.end method

.method private pickFromGallery()V
    .locals 3

    .line 138
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x10

    if-lt v0, v1, :cond_0

    .line 139
    invoke-virtual {p0}, Lcom/mtxny/ibms/PictureSelectorFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    invoke-static {v0, v1}, Landroidx/core/app/ActivityCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x7f0f026b

    .line 142
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/PictureSelectorFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x65

    .line 141
    invoke-virtual {p0, v1, v0, v2}, Lcom/mtxny/ibms/PictureSelectorFragment;->requestPermission(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_0

    .line 145
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/PictureSelectorFragment;->mSelectPictureDialog:Lcom/mtxny/ibms/PictureSelectorDialog;

    invoke-virtual {v0}, Lcom/mtxny/ibms/PictureSelectorDialog;->dismiss()V

    .line 146
    new-instance v0, Landroid/content/Intent;

    const/4 v1, 0x0

    const-string v2, "android.intent.action.PICK"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 148
    sget-object v1, Landroid/provider/MediaStore$Images$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    const-string v2, "image/*"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    const/4 v1, 0x0

    .line 149
    invoke-virtual {p0, v0, v1}, Lcom/mtxny/ibms/PictureSelectorFragment;->startActivityForResult(Landroid/content/Intent;I)V

    :goto_0
    return-void
.end method

.method private takePhoto()V
    .locals 5

    .line 113
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x10

    if-lt v0, v1, :cond_0

    .line 114
    invoke-virtual {p0}, Lcom/mtxny/ibms/PictureSelectorFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-static {v0, v1}, Landroidx/core/app/ActivityCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x7f0f026d

    .line 117
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/PictureSelectorFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x66

    .line 116
    invoke-virtual {p0, v1, v0, v2}, Lcom/mtxny/ibms/PictureSelectorFragment;->requestPermission(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_1

    .line 120
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/PictureSelectorFragment;->mSelectPictureDialog:Lcom/mtxny/ibms/PictureSelectorDialog;

    invoke-virtual {v0}, Lcom/mtxny/ibms/PictureSelectorDialog;->dismiss()V

    .line 122
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/mtxny/ibms/PictureSelectorFragment;->mTempPhotoPath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 123
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.media.action.IMAGE_CAPTURE"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 125
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x18

    const-string v4, "output"

    if-lt v2, v3, :cond_1

    const/4 v2, 0x2

    .line 126
    invoke-virtual {v1, v2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 127
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/mtxny/ibms/PictureSelectorFragment;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".fileProvider"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 128
    invoke-virtual {p0}, Lcom/mtxny/ibms/PictureSelectorFragment;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v2, v0}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    .line 129
    invoke-virtual {v1, v4, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    goto :goto_0

    .line 131
    :cond_1
    invoke-static {v0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v1, v4, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    :goto_0
    const/4 v0, 0x1

    .line 133
    invoke-virtual {p0, v1, v0}, Lcom/mtxny/ibms/PictureSelectorFragment;->startActivityForResult(Landroid/content/Intent;I)V

    :goto_1
    return-void
.end method


# virtual methods
.method public OnSelected(Landroid/view/View;I)V
    .locals 0

    if-eqz p2, :cond_2

    const/4 p1, 0x1

    if-eq p2, p1, :cond_1

    const/4 p1, 0x2

    if-eq p2, p1, :cond_0

    goto :goto_0

    .line 93
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/PictureSelectorFragment;->mSelectPictureDialog:Lcom/mtxny/ibms/PictureSelectorDialog;

    invoke-virtual {p1}, Lcom/mtxny/ibms/PictureSelectorDialog;->dismiss()V

    goto :goto_0

    .line 89
    :cond_1
    invoke-direct {p0}, Lcom/mtxny/ibms/PictureSelectorFragment;->pickFromGallery()V

    goto :goto_0

    .line 85
    :cond_2
    invoke-direct {p0}, Lcom/mtxny/ibms/PictureSelectorFragment;->takePhoto()V

    :goto_0
    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    const/4 v0, -0x1

    if-ne p2, v0, :cond_4

    if-eqz p1, :cond_3

    const/4 p2, 0x1

    if-eq p1, p2, :cond_2

    const/16 p2, 0x45

    if-eq p1, p2, :cond_1

    const/16 p2, 0x60

    if-eq p1, p2, :cond_0

    goto :goto_0

    .line 172
    :cond_0
    invoke-direct {p0, p3}, Lcom/mtxny/ibms/PictureSelectorFragment;->handleCropError(Landroid/content/Intent;)V

    goto :goto_0

    .line 168
    :cond_1
    invoke-direct {p0, p3}, Lcom/mtxny/ibms/PictureSelectorFragment;->handleCropResult(Landroid/content/Intent;)V

    goto :goto_0

    .line 159
    :cond_2
    new-instance p1, Ljava/io/File;

    iget-object p2, p0, Lcom/mtxny/ibms/PictureSelectorFragment;->mTempPhotoPath:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 160
    invoke-static {p1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/PictureSelectorFragment;->startCropActivity(Landroid/net/Uri;)V

    goto :goto_0

    .line 164
    :cond_3
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/PictureSelectorFragment;->startCropActivity(Landroid/net/Uri;)V

    :cond_4
    :goto_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 73
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 74
    new-instance p1, Ljava/io/File;

    invoke-virtual {p0}, Lcom/mtxny/ibms/PictureSelectorFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    const-string v1, "cropImage.jpeg"

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/PictureSelectorFragment;->mDestination:Landroid/net/Uri;

    .line 75
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "photo.jpeg"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/PictureSelectorFragment;->mTempPhotoPath:Ljava/lang/String;

    .line 76
    invoke-static {}, Lcom/mtxny/ibms/PictureSelectorDialog;->getInstance()Lcom/mtxny/ibms/PictureSelectorDialog;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/PictureSelectorFragment;->mSelectPictureDialog:Lcom/mtxny/ibms/PictureSelectorDialog;

    .line 77
    invoke-virtual {p1, p0}, Lcom/mtxny/ibms/PictureSelectorDialog;->setOnSelectedListener(Lcom/mtxny/ibms/PictureSelectorDialog$OnSelectedListener;)V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    const/4 p2, 0x0

    .line 103
    aget p2, p3, p2

    if-nez p2, :cond_1

    const/16 p2, 0x65

    if-ne p1, p2, :cond_0

    .line 105
    invoke-direct {p0}, Lcom/mtxny/ibms/PictureSelectorFragment;->pickFromGallery()V

    goto :goto_0

    :cond_0
    const/16 p2, 0x66

    if-ne p1, p2, :cond_1

    .line 107
    invoke-direct {p0}, Lcom/mtxny/ibms/PictureSelectorFragment;->takePhoto()V

    :cond_1
    :goto_0
    return-void
.end method

.method protected requestPermission(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 8

    .line 265
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/PictureSelectorFragment;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x7f0f026c

    .line 266
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/PictureSelectorFragment;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Lcom/mtxny/ibms/PictureSelectorFragment$1;

    invoke-direct {v4, p0, p1, p3}, Lcom/mtxny/ibms/PictureSelectorFragment$1;-><init>(Lcom/mtxny/ibms/PictureSelectorFragment;Ljava/lang/String;I)V

    const p1, 0x7f0f0246

    .line 272
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/PictureSelectorFragment;->getString(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    const p1, 0x7f0f0245

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/PictureSelectorFragment;->getString(I)Ljava/lang/String;

    move-result-object v7

    move-object v1, p0

    move-object v3, p2

    .line 266
    invoke-virtual/range {v1 .. v7}, Lcom/mtxny/ibms/PictureSelectorFragment;->showAlertDialog(Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/String;

    const/4 v0, 0x0

    aput-object p1, p2, v0

    .line 274
    invoke-virtual {p0, p2, p3}, Lcom/mtxny/ibms/PictureSelectorFragment;->requestPermissions([Ljava/lang/String;I)V

    :goto_0
    return-void
.end method

.method protected selectPicture()V
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/mtxny/ibms/PictureSelectorFragment;->mSelectPictureDialog:Lcom/mtxny/ibms/PictureSelectorDialog;

    invoke-virtual {v0, p0}, Lcom/mtxny/ibms/PictureSelectorDialog;->show(Landroidx/fragment/app/Fragment;)V

    return-void
.end method

.method public setOnPictureSelectedListener(Lcom/mtxny/ibms/PictureSelectorFragment$OnPictureSelectedListener;)V
    .locals 0

    .line 307
    iput-object p1, p0, Lcom/mtxny/ibms/PictureSelectorFragment;->mOnPictureSelectedListener:Lcom/mtxny/ibms/PictureSelectorFragment$OnPictureSelectedListener;

    return-void
.end method

.method protected showAlertDialog(Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;Ljava/lang/String;)V
    .locals 2

    .line 293
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/mtxny/ibms/PictureSelectorFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 294
    invoke-virtual {v0, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 295
    invoke-virtual {v0, p2}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 296
    invoke-virtual {v0, p4, p3}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 297
    invoke-virtual {v0, p6, p5}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 298
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method public startCropActivity(Landroid/net/Uri;)V
    .locals 3

    .line 186
    new-instance v0, Lcom/yalantis/ucrop/UCrop$Options;

    invoke-direct {v0}, Lcom/yalantis/ucrop/UCrop$Options;-><init>()V

    .line 190
    invoke-virtual {p0}, Lcom/mtxny/ibms/PictureSelectorFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f06003f

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/yalantis/ucrop/UCrop$Options;->setStatusBarColor(I)V

    const/4 v1, 0x1

    .line 192
    invoke-virtual {v0, v1}, Lcom/yalantis/ucrop/UCrop$Options;->setHideBottomControls(Z)V

    .line 194
    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {v0, v1}, Lcom/yalantis/ucrop/UCrop$Options;->setCompressionFormat(Landroid/graphics/Bitmap$CompressFormat;)V

    const/16 v1, 0x64

    .line 196
    invoke-virtual {v0, v1}, Lcom/yalantis/ucrop/UCrop$Options;->setCompressionQuality(I)V

    .line 201
    iget-object v1, p0, Lcom/mtxny/ibms/PictureSelectorFragment;->mDestination:Landroid/net/Uri;

    invoke-static {p1, v1}, Lcom/yalantis/ucrop/UCrop;->of(Landroid/net/Uri;Landroid/net/Uri;)Lcom/yalantis/ucrop/UCrop;

    move-result-object p1

    const/high16 v1, 0x3f800000    # 1.0f

    .line 203
    invoke-virtual {p1, v1, v1}, Lcom/yalantis/ucrop/UCrop;->withAspectRatio(FF)Lcom/yalantis/ucrop/UCrop;

    move-result-object p1

    const/16 v1, 0x200

    .line 205
    invoke-virtual {p1, v1, v1}, Lcom/yalantis/ucrop/UCrop;->withMaxResultSize(II)Lcom/yalantis/ucrop/UCrop;

    move-result-object p1

    .line 207
    invoke-virtual {p1, v0}, Lcom/yalantis/ucrop/UCrop;->withOptions(Lcom/yalantis/ucrop/UCrop$Options;)Lcom/yalantis/ucrop/UCrop;

    move-result-object p1

    .line 208
    invoke-virtual {p0}, Lcom/mtxny/ibms/PictureSelectorFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0, p0}, Lcom/yalantis/ucrop/UCrop;->start(Landroid/content/Context;Landroidx/fragment/app/Fragment;)V

    return-void
.end method

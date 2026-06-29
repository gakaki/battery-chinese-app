.class public Lcom/xtao/barcodescan/ui/ScanPreviewActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "SourceFile"


# static fields
.field public static OooOO0O:Ljava/lang/ref/WeakReference;


# instance fields
.field public OooO:Lcom/xtao/barcodescan/view/ScanActionMenuView;

.field public OooO00o:Lcom/xtao/barcodescan/ui/ScanPreviewActivity;

.field public OooO0O0:Z

.field public OooO0OO:LOooO0o/OooO0OO;

.field public OooO0Oo:LOooO0o0/OooO0o0;

.field public OooO0o:Landroidx/camera/view/PreviewView;

.field public OooO0o0:Landroid/view/View;

.field public OooO0oO:Lcom/xtao/barcodescan/view/ViewfinderView;

.field public OooO0oo:Lcom/xtao/barcodescan/view/ScanResultPointView;

.field public OooOO0:Landroid/widget/RelativeLayout;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0O0:Z

    return-void
.end method


# virtual methods
.method public final OooO00o()V
    .locals 4

    .line 1
    iget-boolean v0, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0O0:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iput-boolean v1, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0O0:Z

    iget-object v0, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO:Lcom/xtao/barcodescan/view/ScanActionMenuView;

    .line 2
    iget-object v2, v0, Lcom/xtao/barcodescan/view/ScanActionMenuView;->OooO0O0:Landroid/widget/ImageView;

    .line 3
    sget v3, Lcom/xtao/barcodescan/R$drawable;->mn_icon_scan_flash_light_off:I

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v2, v0, Lcom/xtao/barcodescan/view/ScanActionMenuView;->OooO0OO:Landroid/widget/TextView;

    iget-object v0, v0, Lcom/xtao/barcodescan/view/ScanActionMenuView;->OooO:LOooO0o/OooO0OO;

    .line 4
    iget-object v0, v0, LOooO0o/OooO0OO;->OooOOo:Ljava/lang/String;

    .line 5
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 6
    iget-object v0, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0Oo:LOooO0o0/OooO0o0;

    .line 7
    iget-object v0, v0, LOooO0o0/OooO0o0;->OooO0OO:Landroidx/camera/core/Camera;

    if-eqz v0, :cond_0

    .line 8
    invoke-interface {v0}, Landroidx/camera/core/Camera;->getCameraControl()Landroidx/camera/core/CameraControl;

    move-result-object v0

    invoke-interface {v0, v1}, Landroidx/camera/core/CameraControl;->enableTorch(Z)Lcom/google/common/util/concurrent/ListenableFuture;

    :cond_0
    const/4 v0, 0x0

    .line 9
    sput-object v0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooOO0O:Ljava/lang/ref/WeakReference;

    iget-object v0, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0oO:Lcom/xtao/barcodescan/view/ViewfinderView;

    invoke-virtual {v0}, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO00o()V

    iget-object v0, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0Oo:LOooO0o0/OooO0o0;

    invoke-virtual {v0}, LOooO0o0/OooO0o0;->OooO00o()V

    iget-object v0, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooOO0:Landroid/widget/RelativeLayout;

    iget-object v2, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0oO:Lcom/xtao/barcodescan/view/ViewfinderView;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooOO0:Landroid/widget/RelativeLayout;

    iget-object v2, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0o:Landroidx/camera/view/PreviewView;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooOO0:Landroid/widget/RelativeLayout;

    iget-object v2, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO:Lcom/xtao/barcodescan/view/ScanActionMenuView;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    iget-object v0, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0OO:LOooO0o/OooO0OO;

    .line 10
    iget v0, v0, LOooO0o/OooO0OO;->OooOO0:I

    if-nez v0, :cond_1

    .line 11
    sget v0, Lcom/xtao/barcodescan/R$anim;->mn_scan_activity_bottom_out:I

    :cond_1
    invoke-virtual {p0, v1, v0}, Landroidx/appcompat/app/AppCompatActivity;->overridePendingTransition(II)V

    return-void
.end method

.method public final OooO0O0()V
    .locals 3

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    const/16 v2, 0x271c

    if-lt v0, v1, :cond_0

    const-string v0, "android.permission.READ_MEDIA_IMAGES"

    invoke-static {p0, v0}, Ldc/squareup/okio/Okio$$ExternalSyntheticApiModelOutline0;->m(Landroidx/appcompat/app/AppCompatActivity;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_1

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v2}, Ldc/squareup/okio/Okio$$ExternalSyntheticApiModelOutline0;->m(Landroidx/appcompat/app/AppCompatActivity;[Ljava/lang/String;I)V

    return-void

    :cond_0
    const/16 v1, 0x17

    if-lt v0, v1, :cond_1

    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"

    invoke-static {p0, v0}, Ldc/squareup/okio/Okio$$ExternalSyntheticApiModelOutline0;->m(Landroidx/appcompat/app/AppCompatActivity;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v2}, Ldc/squareup/okio/Okio$$ExternalSyntheticApiModelOutline0;->m(Landroidx/appcompat/app/AppCompatActivity;[Ljava/lang/String;I)V

    return-void

    .line 2
    :cond_1
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "android.intent.action.PICK"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "image/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const/16 v1, 0x271a

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method public final onActivityResult(IILandroid/content/Intent;)V
    .locals 9

    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/FragmentActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x271a

    if-ne p1, v0, :cond_8

    const/4 p1, -0x1

    if-ne p2, p1, :cond_8

    if-nez p3, :cond_0

    goto/16 :goto_9

    :cond_0
    iget-object p1, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO00o:Lcom/xtao/barcodescan/ui/ScanPreviewActivity;

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    const/4 p3, 0x0

    const/4 v0, 0x0

    .line 1
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v3, 0x1

    iput-boolean v3, v2, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    invoke-static {v1, v0, v2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v5, v4, Landroid/util/DisplayMetrics;->heightPixels:I

    iget v4, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v6, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    iget v7, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    int-to-float v6, v6

    int-to-float v5, v5

    div-float/2addr v6, v5

    float-to-double v5, v6

    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    double-to-int v5, v5

    int-to-float v6, v7

    int-to-float v4, v4

    div-float/2addr v6, v4

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v6

    double-to-int v4, v6

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    if-le v4, v3, :cond_1

    iput v4, v2, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    :cond_1
    iput-boolean p3, v2, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-static {p1, v0, v2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v1, :cond_2

    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    goto :goto_0

    :catch_0
    move-exception p1

    goto :goto_1

    :cond_2
    :goto_0
    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_3

    :goto_1
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_3

    :catchall_0
    move-exception p2

    move-object v0, p2

    move-object p2, p1

    move-object p1, v0

    goto :goto_4

    :catch_1
    move-exception p2

    move-object v8, p2

    move-object p2, p1

    move-object p1, v8

    goto :goto_2

    :catchall_1
    move-exception p1

    move-object p2, v0

    goto :goto_4

    :catch_2
    move-exception p1

    move-object p2, v0

    goto :goto_2

    :catchall_2
    move-exception p1

    move-object p2, v0

    goto :goto_5

    :catch_3
    move-exception p1

    move-object p2, v0

    move-object v1, p2

    :goto_2
    :try_start_4
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    if-eqz v1, :cond_3

    :try_start_5
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    :cond_3
    if-eqz p2, :cond_4

    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0

    :cond_4
    :goto_3
    if-nez v0, :cond_5

    .line 2
    const-string p1, "======"

    const-string p2, "decodeAbleBitmap == null"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_5
    iget-object p1, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0Oo:LOooO0o0/OooO0o0;

    .line 3
    iget-object p1, p1, LOooO0o0/OooO0o0;->OooOO0:LOooO0O0/OooO0Oo;

    .line 4
    iput-boolean p3, p1, LOooO0O0/OooO0Oo;->OooO0OO:Z

    .line 5
    new-instance p1, Ljava/lang/Thread;

    new-instance p2, LOooO0oO/OooO0oo;

    invoke-direct {p2, p0, v0}, LOooO0oO/OooO0oo;-><init>(Lcom/xtao/barcodescan/ui/ScanPreviewActivity;Landroid/graphics/Bitmap;)V

    invoke-direct {p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void

    :catchall_3
    move-exception p1

    :goto_4
    move-object v0, v1

    :goto_5
    if-eqz v0, :cond_6

    .line 6
    :try_start_6
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    goto :goto_6

    :catch_4
    move-exception p2

    goto :goto_7

    :cond_6
    :goto_6
    if-eqz p2, :cond_7

    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_4

    goto :goto_8

    :goto_7
    invoke-virtual {p2}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_7
    :goto_8
    throw p1

    :cond_8
    :goto_9
    return-void
.end method

.method public final onBackPressed()V
    .locals 2

    iget-object v0, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0oo:Lcom/xtao/barcodescan/view/ScanResultPointView;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0Oo:LOooO0o0/OooO0o0;

    const/4 v1, 0x1

    .line 1
    iget-object v0, v0, LOooO0o0/OooO0o0;->OooOO0:LOooO0O0/OooO0Oo;

    .line 2
    iput-boolean v1, v0, LOooO0O0/OooO0Oo;->OooO0OO:Z

    .line 3
    iget-object v0, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0oo:Lcom/xtao/barcodescan/view/ScanResultPointView;

    .line 4
    iget-object v0, v0, Lcom/xtao/barcodescan/view/ScanResultPointView;->OooOO0:Landroid/widget/FrameLayout;

    .line 5
    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 6
    iget-object v0, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0oo:Lcom/xtao/barcodescan/view/ScanResultPointView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    .line 7
    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const/4 v1, 0x2

    invoke-virtual {p0, v1, v0}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V

    invoke-virtual {p0}, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO00o()V

    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 5

    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    sget p1, Lcom/xtao/barcodescan/R$layout;->mn_scan_activity_scan_preview:I

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setContentView(I)V

    iput-object p0, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO00o:Lcom/xtao/barcodescan/ui/ScanPreviewActivity;

    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p1, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooOO0O:Ljava/lang/ref/WeakReference;

    .line 1
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "INTENT_KEY_CONFIG_MODEL"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, LOooO0o/OooO0OO;

    iput-object p1, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0OO:LOooO0o/OooO0OO;

    if-nez p1, :cond_0

    new-instance p1, LOooO0o/OooO00o;

    invoke-direct {p1}, LOooO0o/OooO00o;-><init>()V

    .line 2
    new-instance v0, LOooO0o/OooO0OO;

    invoke-direct {v0, p1}, LOooO0o/OooO0OO;-><init>(LOooO0o/OooO00o;)V

    .line 3
    iput-object v0, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0OO:LOooO0o/OooO0OO;

    .line 4
    :cond_0
    sget p1, Lcom/xtao/barcodescan/R$id;->rl_act_root:I

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    iput-object p1, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooOO0:Landroid/widget/RelativeLayout;

    sget p1, Lcom/xtao/barcodescan/R$id;->previewView:I

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/camera/view/PreviewView;

    iput-object p1, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0o:Landroidx/camera/view/PreviewView;

    sget-object v0, Landroidx/camera/view/PreviewView$ScaleType;->FILL_CENTER:Landroidx/camera/view/PreviewView$ScaleType;

    invoke-virtual {p1, v0}, Landroidx/camera/view/PreviewView;->setScaleType(Landroidx/camera/view/PreviewView$ScaleType;)V

    sget p1, Lcom/xtao/barcodescan/R$id;->fakeStatusBar:I

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0o0:Landroid/view/View;

    sget p1, Lcom/xtao/barcodescan/R$id;->viewfinderView:I

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/xtao/barcodescan/view/ViewfinderView;

    iput-object p1, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0oO:Lcom/xtao/barcodescan/view/ViewfinderView;

    sget p1, Lcom/xtao/barcodescan/R$id;->action_menu_view:I

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/xtao/barcodescan/view/ScanActionMenuView;

    iput-object p1, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO:Lcom/xtao/barcodescan/view/ScanActionMenuView;

    sget p1, Lcom/xtao/barcodescan/R$id;->result_point_view:I

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/xtao/barcodescan/view/ScanResultPointView;

    iput-object p1, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0oo:Lcom/xtao/barcodescan/view/ScanResultPointView;

    iget-object p1, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO:Lcom/xtao/barcodescan/view/ScanActionMenuView;

    new-instance v0, LOooO0oO/OooO0O0;

    invoke-direct {v0, p0}, LOooO0oO/OooO0O0;-><init>(Lcom/xtao/barcodescan/ui/ScanPreviewActivity;)V

    invoke-virtual {p1, v0}, Lcom/xtao/barcodescan/view/ScanActionMenuView;->setOnScanActionMenuListener(LOooO/OooO0Oo;)V

    iget-object p1, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0oo:Lcom/xtao/barcodescan/view/ScanResultPointView;

    new-instance v0, LOooO0oO/OooO0OO;

    invoke-direct {v0, p0}, LOooO0oO/OooO0OO;-><init>(Lcom/xtao/barcodescan/ui/ScanPreviewActivity;)V

    invoke-virtual {p1, v0}, Lcom/xtao/barcodescan/view/ScanResultPointView;->setOnResultPointClickListener(LOooO/OooO0oo;)V

    iget-object p1, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0oO:Lcom/xtao/barcodescan/view/ViewfinderView;

    iget-object v0, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0OO:LOooO0o/OooO0OO;

    invoke-virtual {p1, v0}, Lcom/xtao/barcodescan/view/ViewfinderView;->setScanConfig(LOooO0o/OooO0OO;)V

    iget-object p1, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0oo:Lcom/xtao/barcodescan/view/ScanResultPointView;

    iget-object v0, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0OO:LOooO0o/OooO0OO;

    invoke-virtual {p1, v0}, Lcom/xtao/barcodescan/view/ScanResultPointView;->setScanConfig(LOooO0o/OooO0OO;)V

    iget-object p1, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO:Lcom/xtao/barcodescan/view/ScanActionMenuView;

    iget-object v0, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0OO:LOooO0o/OooO0OO;

    .line 5
    iput-object v0, p1, Lcom/xtao/barcodescan/view/ScanActionMenuView;->OooO:LOooO0o/OooO0OO;

    .line 6
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p1, Lcom/xtao/barcodescan/view/ScanActionMenuView;->OooO0o:Landroid/widget/RelativeLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p1, Lcom/xtao/barcodescan/view/ScanActionMenuView;->OooO:LOooO0o/OooO0OO;

    .line 7
    iget-boolean v2, v0, LOooO0o/OooO0OO;->OooOOO:Z

    .line 8
    iget-object v3, p1, Lcom/xtao/barcodescan/view/ScanActionMenuView;->OooO0OO:Landroid/widget/TextView;

    .line 9
    iget-object v0, v0, LOooO0o/OooO0OO;->OooOOo:Ljava/lang/String;

    .line 10
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v0, 0x8

    if-eqz v2, :cond_1

    iget-object v2, p1, Lcom/xtao/barcodescan/view/ScanActionMenuView;->OooO00o:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_1
    iget-object v2, p1, Lcom/xtao/barcodescan/view/ScanActionMenuView;->OooO00o:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_0
    iget-object v2, p1, Lcom/xtao/barcodescan/view/ScanActionMenuView;->OooO:LOooO0o/OooO0OO;

    .line 11
    iget-boolean v2, v2, LOooO0o/OooO0OO;->OooO00o:Z

    if-nez v2, :cond_2

    .line 12
    iget-object p1, p1, Lcom/xtao/barcodescan/view/ScanActionMenuView;->OooO0o0:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 13
    :cond_2
    sget-object p1, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooOO0O:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/Context;

    iget-object v0, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0o:Landroidx/camera/view/PreviewView;

    .line 14
    new-instance v2, LOooO0o0/OooO0o0;

    invoke-direct {v2, p1, v0}, LOooO0o0/OooO0o0;-><init>(Landroid/content/Context;Landroidx/camera/view/PreviewView;)V

    .line 15
    iput-object v2, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0Oo:LOooO0o0/OooO0o0;

    iget-object p1, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0OO:LOooO0o/OooO0OO;

    .line 16
    iput-object p1, v2, LOooO0o0/OooO0o0;->OooOO0o:LOooO0o/OooO0OO;

    .line 17
    iget-object v0, v2, LOooO0o0/OooO0o0;->OooOOO0:LOooO0oo/OooO00o;

    .line 18
    iget-boolean v3, p1, LOooO0o/OooO0OO;->OooO0O0:Z

    .line 19
    iput-boolean v3, v0, LOooO0oo/OooO00o;->OooO0Oo:Z

    .line 20
    iget-boolean p1, p1, LOooO0o/OooO0OO;->OooO0OO:Z

    .line 21
    iput-boolean p1, v0, LOooO0oo/OooO00o;->OooO0o0:Z

    .line 22
    new-instance p1, LOooO0oO/OooO00o;

    invoke-direct {p1, p0}, LOooO0oO/OooO00o;-><init>(Lcom/xtao/barcodescan/ui/ScanPreviewActivity;)V

    .line 23
    iput-object p1, v2, LOooO0o0/OooO0o0;->OooOO0O:LOooO0OO/OooO00o;

    .line 24
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 25
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/high16 v2, -0x80000000

    invoke-virtual {v0, v2}, Landroid/view/Window;->addFlags(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x500

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 26
    iget-object v0, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO00o:Lcom/xtao/barcodescan/ui/ScanPreviewActivity;

    .line 27
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "dimen"

    const-string v3, "android"

    const-string v4, "status_bar_height"

    invoke-virtual {v1, v4, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 28
    iget-object v1, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0o0:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v0, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0o0:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0OO:LOooO0o/OooO0OO;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0OO:LOooO0o/OooO0OO;

    .line 29
    iget-object v0, v0, LOooO0o/OooO0OO;->OooOOOo:Ljava/lang/String;

    .line 30
    iget-object v1, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0o0:Landroid/view/View;

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    const/16 v0, 0x17

    if-lt p1, v0, :cond_4

    .line 31
    const-string p1, "android.permission.CAMERA"

    invoke-static {p0, p1}, Ldc/squareup/okio/Okio$$ExternalSyntheticApiModelOutline0;->m(Landroidx/appcompat/app/AppCompatActivity;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_3

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x271b

    invoke-static {p0, p1, v0}, Ldc/squareup/okio/Okio$$ExternalSyntheticApiModelOutline0;->m(Landroidx/appcompat/app/AppCompatActivity;[Ljava/lang/String;I)V

    return-void

    .line 32
    :cond_3
    iget-object p1, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0Oo:LOooO0o0/OooO0o0;

    .line 33
    iget-object v0, p1, LOooO0o0/OooO0o0;->OooO:Landroid/content/Context;

    .line 34
    invoke-static {v0}, Landroidx/camera/lifecycle/ProcessCameraProvider;->getInstance(Landroid/content/Context;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v0

    iput-object v0, p1, LOooO0o0/OooO0o0;->OooO00o:Lcom/google/common/util/concurrent/ListenableFuture;

    new-instance v1, LOooO0o0/OooO00o;

    invoke-direct {v1, p1}, LOooO0o0/OooO00o;-><init>(LOooO0o0/OooO0o0;)V

    iget-object p1, p1, LOooO0o0/OooO0o0;->OooO:Landroid/content/Context;

    invoke-static {p1}, Landroidx/core/content/ContextCompat;->getMainExecutor(Landroid/content/Context;)Ljava/util/concurrent/Executor;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Lcom/google/common/util/concurrent/ListenableFuture;->addListener(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    return-void

    .line 35
    :cond_4
    iget-object p1, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0Oo:LOooO0o0/OooO0o0;

    .line 36
    iget-object v0, p1, LOooO0o0/OooO0o0;->OooO:Landroid/content/Context;

    .line 37
    invoke-static {v0}, Landroidx/camera/lifecycle/ProcessCameraProvider;->getInstance(Landroid/content/Context;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v0

    iput-object v0, p1, LOooO0o0/OooO0o0;->OooO00o:Lcom/google/common/util/concurrent/ListenableFuture;

    new-instance v1, LOooO0o0/OooO00o;

    invoke-direct {v1, p1}, LOooO0o0/OooO00o;-><init>(LOooO0o0/OooO0o0;)V

    iget-object p1, p1, LOooO0o0/OooO0o0;->OooO:Landroid/content/Context;

    invoke-static {p1}, Landroidx/core/content/ContextCompat;->getMainExecutor(Landroid/content/Context;)Ljava/util/concurrent/Executor;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Lcom/google/common/util/concurrent/ListenableFuture;->addListener(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    return-void
.end method

.method public final onDestroy()V
    .locals 1

    iget-object v0, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0Oo:LOooO0o0/OooO0o0;

    invoke-virtual {v0}, LOooO0o0/OooO0o0;->OooO00o()V

    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    return-void
.end method

.method public final onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 3

    const/16 v0, 0x271b

    const/4 v1, 0x0

    if-eq p1, v0, :cond_2

    const/16 v0, 0x271c

    if-eq p1, v0, :cond_0

    goto/16 :goto_0

    :cond_0
    aget v0, p3, v1

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0O0()V

    goto :goto_0

    .line 1
    :cond_1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget v1, Lcom/xtao/barcodescan/R$string;->bar_goto_setting:I

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Lcom/xtao/barcodescan/R$string;->bar_sure:I

    new-instance v2, LOooO0oO/OooOO0;

    invoke-direct {v2, p0}, LOooO0oO/OooOO0;-><init>(Lcom/xtao/barcodescan/ui/ScanPreviewActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Lcom/xtao/barcodescan/R$string;->bar_cancel:I

    new-instance v2, LOooO0oO/OooO;

    invoke-direct {v2}, LOooO0oO/OooO;-><init>()V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    goto :goto_0

    .line 2
    :cond_2
    aget v0, p3, v1

    if-nez v0, :cond_3

    .line 3
    iget-object v0, p0, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0Oo:LOooO0o0/OooO0o0;

    .line 4
    iget-object v1, v0, LOooO0o0/OooO0o0;->OooO:Landroid/content/Context;

    .line 5
    invoke-static {v1}, Landroidx/camera/lifecycle/ProcessCameraProvider;->getInstance(Landroid/content/Context;)Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v1

    iput-object v1, v0, LOooO0o0/OooO0o0;->OooO00o:Lcom/google/common/util/concurrent/ListenableFuture;

    new-instance v2, LOooO0o0/OooO00o;

    invoke-direct {v2, v0}, LOooO0o0/OooO00o;-><init>(LOooO0o0/OooO0o0;)V

    iget-object v0, v0, LOooO0o0/OooO0o0;->OooO:Landroid/content/Context;

    invoke-static {v0}, Landroidx/core/content/ContextCompat;->getMainExecutor(Landroid/content/Context;)Ljava/util/concurrent/Executor;

    move-result-object v0

    invoke-interface {v1, v2, v0}, Lcom/google/common/util/concurrent/ListenableFuture;->addListener(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    goto :goto_0

    .line 6
    :cond_3
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    sget v1, Lcom/xtao/barcodescan/R$string;->bar_goto_setting:I

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Lcom/xtao/barcodescan/R$string;->bar_sure:I

    new-instance v2, LOooO0oO/OooOO0;

    invoke-direct {v2, p0}, LOooO0oO/OooOO0;-><init>(Lcom/xtao/barcodescan/ui/ScanPreviewActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    sget v1, Lcom/xtao/barcodescan/R$string;->bar_cancel:I

    new-instance v2, LOooO0oO/OooO;

    invoke-direct {v2}, LOooO0oO/OooO;-><init>()V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 7
    :goto_0
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/FragmentActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    return-void
.end method

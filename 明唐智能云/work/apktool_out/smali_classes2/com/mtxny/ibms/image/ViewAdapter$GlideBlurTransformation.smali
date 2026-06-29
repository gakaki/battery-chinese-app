.class public Lcom/mtxny/ibms/image/ViewAdapter$GlideBlurTransformation;
.super Lcom/bumptech/glide/load/resource/bitmap/CenterCrop;
.source "ViewAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/image/ViewAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "GlideBlurTransformation"
.end annotation


# instance fields
.field private context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 145
    invoke-direct {p0}, Lcom/bumptech/glide/load/resource/bitmap/CenterCrop;-><init>()V

    .line 146
    iput-object p1, p0, Lcom/mtxny/ibms/image/ViewAdapter$GlideBlurTransformation;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method protected transform(Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
    .locals 4

    .line 151
    invoke-super {p0, p1, p2, p3, p4}, Lcom/bumptech/glide/load/resource/bitmap/CenterCrop;->transform(Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 152
    iget-object p2, p0, Lcom/mtxny/ibms/image/ViewAdapter$GlideBlurTransformation;->context:Landroid/content/Context;

    int-to-double v0, p3

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    mul-double v0, v0, v2

    double-to-int p3, v0

    int-to-double v0, p4

    mul-double v0, v0, v2

    double-to-int p4, v0

    const/high16 v0, 0x41c80000    # 25.0f

    invoke-static {p2, p1, v0, p3, p4}, Lcom/mtxny/ibms/util/BlurBitmapUtil;->blurBitmap(Landroid/content/Context;Landroid/graphics/Bitmap;FII)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public updateDiskCacheKey(Ljava/security/MessageDigest;)V
    .locals 0

    return-void
.end method

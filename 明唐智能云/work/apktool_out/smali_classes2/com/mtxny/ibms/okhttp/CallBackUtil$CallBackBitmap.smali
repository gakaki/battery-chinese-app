.class public abstract Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackBitmap;
.super Lcom/mtxny/ibms/okhttp/CallBackUtil;
.source "CallBackUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/okhttp/CallBackUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "CallBackBitmap"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mtxny/ibms/okhttp/CallBackUtil<",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field private mTargetHeight:I

.field private mTargetWidth:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 119
    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/CallBackUtil;-><init>()V

    return-void
.end method

.method public constructor <init>(II)V
    .locals 0

    .line 124
    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/CallBackUtil;-><init>()V

    .line 125
    iput p1, p0, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackBitmap;->mTargetWidth:I

    .line 126
    iput p2, p0, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackBitmap;->mTargetHeight:I

    return-void
.end method

.method public constructor <init>(Landroid/widget/ImageView;)V
    .locals 1

    .line 131
    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/CallBackUtil;-><init>()V

    .line 132
    invoke-virtual {p1}, Landroid/widget/ImageView;->getWidth()I

    move-result v0

    .line 133
    invoke-virtual {p1}, Landroid/widget/ImageView;->getHeight()I

    move-result p1

    if-lez v0, :cond_0

    if-lez p1, :cond_0

    .line 137
    iput v0, p0, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackBitmap;->mTargetWidth:I

    .line 138
    iput p1, p0, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackBitmap;->mTargetHeight:I

    return-void

    .line 135
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "\u65e0\u6cd5\u83b7\u53d6ImageView\u7684width\u6216height"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private getZoomBitmap(Lokhttp3/Response;)Landroid/graphics/Bitmap;
    .locals 7

    .line 158
    :try_start_0
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->bytes()[B

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 160
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    const/4 p1, 0x0

    .line 162
    :goto_0
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x1

    .line 163
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 165
    array-length v2, p1

    const/4 v3, 0x0

    invoke-static {p1, v3, v2, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 166
    iget v2, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 167
    iget v4, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    int-to-float v2, v2

    .line 169
    iget v5, p0, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackBitmap;->mTargetWidth:I

    int-to-float v5, v5

    div-float/2addr v2, v5

    float-to-double v5, v2

    invoke-static {v5, v6}, Ljava/lang/Math;->floor(D)D

    move-result-wide v5

    double-to-int v2, v5

    int-to-float v4, v4

    .line 170
    iget v5, p0, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackBitmap;->mTargetHeight:I

    int-to-float v5, v5

    div-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-int v4, v4

    if-gt v2, v1, :cond_0

    if-le v4, v1, :cond_1

    .line 172
    :cond_0
    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 174
    :cond_1
    iput v1, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 175
    iput-boolean v3, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 176
    array-length v1, p1

    invoke-static {p1, v3, v1, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_2

    return-object p1

    .line 179
    :cond_2
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Failed to decode stream."

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public onParseResponse(Lokhttp3/Call;Lokhttp3/Response;)Landroid/graphics/Bitmap;
    .locals 0

    .line 145
    iget p1, p0, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackBitmap;->mTargetWidth:I

    if-eqz p1, :cond_1

    iget p1, p0, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackBitmap;->mTargetHeight:I

    if-nez p1, :cond_0

    goto :goto_0

    .line 148
    :cond_0
    invoke-direct {p0, p2}, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackBitmap;->getZoomBitmap(Lokhttp3/Response;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1

    .line 146
    :cond_1
    :goto_0
    invoke-virtual {p2}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic onParseResponse(Lokhttp3/Call;Lokhttp3/Response;)Ljava/lang/Object;
    .locals 0

    .line 115
    invoke-virtual {p0, p1, p2}, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackBitmap;->onParseResponse(Lokhttp3/Call;Lokhttp3/Response;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

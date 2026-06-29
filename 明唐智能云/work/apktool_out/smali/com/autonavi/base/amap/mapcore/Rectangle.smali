.class public Lcom/autonavi/base/amap/mapcore/Rectangle;
.super Ljava/lang/Object;
.source "Rectangle.java"


# instance fields
.field private beyond180Mode:I

.field public bottom:F

.field public clipMapRect:[Lcom/autonavi/base/amap/mapcore/FPoint;

.field public clipRect:[Lcom/autonavi/amap/mapcore/IPoint;

.field private jniClipRect:[I

.field public left:F

.field public rect:Landroid/graphics/Rect;

.field public right:F

.field public top:F


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    const/4 v0, 0x0

    .line 46
    iput v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->beyond180Mode:I

    const/4 v0, 0x0

    .line 60
    iput-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->clipRect:[Lcom/autonavi/amap/mapcore/IPoint;

    .line 71
    iput-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->clipMapRect:[Lcom/autonavi/base/amap/mapcore/FPoint;

    const/16 v0, 0x8

    new-array v0, v0, [I

    .line 76
    iput-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->jniClipRect:[I

    return-void
.end method

.method public constructor <init>(FFFF)V
    .locals 1

    .line 284
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    const/4 v0, 0x0

    .line 46
    iput v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->beyond180Mode:I

    const/4 v0, 0x0

    .line 60
    iput-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->clipRect:[Lcom/autonavi/amap/mapcore/IPoint;

    .line 71
    iput-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->clipMapRect:[Lcom/autonavi/base/amap/mapcore/FPoint;

    const/16 v0, 0x8

    new-array v0, v0, [I

    .line 76
    iput-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->jniClipRect:[I

    cmpl-float v0, p1, p2

    if-gez v0, :cond_1

    cmpg-float v0, p4, p3

    if-gtz v0, :cond_0

    goto :goto_0

    .line 288
    :cond_0
    iput p1, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->left:F

    .line 289
    iput p2, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->right:F

    .line 290
    iput p4, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->top:F

    .line 291
    iput p3, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->bottom:F

    :cond_1
    :goto_0
    return-void
.end method

.method public constructor <init>(Landroid/graphics/Rect;II)V
    .locals 1

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    const/4 v0, 0x0

    .line 46
    iput v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->beyond180Mode:I

    const/4 v0, 0x0

    .line 60
    iput-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->clipRect:[Lcom/autonavi/amap/mapcore/IPoint;

    .line 71
    iput-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->clipMapRect:[Lcom/autonavi/base/amap/mapcore/FPoint;

    const/16 v0, 0x8

    new-array v0, v0, [I

    .line 76
    iput-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->jniClipRect:[I

    .line 88
    iput-object p1, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    if-eqz p1, :cond_0

    .line 90
    invoke-virtual {p0, p1, p2, p3}, Lcom/autonavi/base/amap/mapcore/Rectangle;->updateRect(Landroid/graphics/Rect;II)V

    .line 91
    invoke-direct {p0}, Lcom/autonavi/base/amap/mapcore/Rectangle;->updateClipRect()V

    .line 92
    invoke-virtual {p1}, Landroid/graphics/Rect;->centerX()I

    move-result p2

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerY()I

    move-result p1

    invoke-direct {p0, p2, p1}, Lcom/autonavi/base/amap/mapcore/Rectangle;->updateClipMapRect(II)V

    :cond_0
    return-void
.end method

.method private updateClipMapRect(II)V
    .locals 7

    .line 151
    iget-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->clipMapRect:[Lcom/autonavi/base/amap/mapcore/FPoint;

    const/4 v1, 0x3

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-nez v0, :cond_0

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/autonavi/base/amap/mapcore/FPoint;

    .line 152
    iput-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->clipMapRect:[Lcom/autonavi/base/amap/mapcore/FPoint;

    const/4 v5, 0x0

    .line 153
    invoke-static {v5, v5}, Lcom/autonavi/base/amap/mapcore/FPoint;->obtain(FF)Lcom/autonavi/base/amap/mapcore/FPoint;

    move-result-object v6

    aput-object v6, v0, v2

    .line 154
    iget-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->clipMapRect:[Lcom/autonavi/base/amap/mapcore/FPoint;

    invoke-static {v5, v5}, Lcom/autonavi/base/amap/mapcore/FPoint;->obtain(FF)Lcom/autonavi/base/amap/mapcore/FPoint;

    move-result-object v6

    aput-object v6, v0, v4

    .line 155
    iget-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->clipMapRect:[Lcom/autonavi/base/amap/mapcore/FPoint;

    invoke-static {v5, v5}, Lcom/autonavi/base/amap/mapcore/FPoint;->obtain(FF)Lcom/autonavi/base/amap/mapcore/FPoint;

    move-result-object v6

    aput-object v6, v0, v3

    .line 156
    iget-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->clipMapRect:[Lcom/autonavi/base/amap/mapcore/FPoint;

    invoke-static {v5, v5}, Lcom/autonavi/base/amap/mapcore/FPoint;->obtain(FF)Lcom/autonavi/base/amap/mapcore/FPoint;

    move-result-object v5

    aput-object v5, v0, v1

    .line 159
    :cond_0
    iget-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    if-eqz v0, :cond_1

    .line 160
    iget-object v5, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->clipMapRect:[Lcom/autonavi/base/amap/mapcore/FPoint;

    aget-object v5, v5, v2

    iget v0, v0, Landroid/graphics/Rect;->left:I

    sub-int/2addr v0, p1

    int-to-float v0, v0

    iput v0, v5, Lcom/autonavi/base/amap/mapcore/FPoint;->x:F

    .line 161
    iget-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->clipMapRect:[Lcom/autonavi/base/amap/mapcore/FPoint;

    aget-object v0, v0, v2

    iget-object v5, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->top:I

    sub-int/2addr v5, p2

    int-to-float v5, v5

    iput v5, v0, Lcom/autonavi/base/amap/mapcore/FPoint;->y:F

    .line 163
    iget-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->clipMapRect:[Lcom/autonavi/base/amap/mapcore/FPoint;

    aget-object v0, v0, v4

    iget-object v5, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->right:I

    sub-int/2addr v5, p1

    int-to-float v5, v5

    iput v5, v0, Lcom/autonavi/base/amap/mapcore/FPoint;->x:F

    .line 164
    iget-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->clipMapRect:[Lcom/autonavi/base/amap/mapcore/FPoint;

    aget-object v0, v0, v4

    iget-object v5, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->top:I

    sub-int/2addr v5, p2

    int-to-float v5, v5

    iput v5, v0, Lcom/autonavi/base/amap/mapcore/FPoint;->y:F

    .line 166
    iget-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->clipMapRect:[Lcom/autonavi/base/amap/mapcore/FPoint;

    aget-object v0, v0, v3

    iget-object v5, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->right:I

    sub-int/2addr v5, p1

    int-to-float v5, v5

    iput v5, v0, Lcom/autonavi/base/amap/mapcore/FPoint;->x:F

    .line 167
    iget-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->clipMapRect:[Lcom/autonavi/base/amap/mapcore/FPoint;

    aget-object v0, v0, v3

    iget-object v5, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v5, p2

    int-to-float v5, v5

    iput v5, v0, Lcom/autonavi/base/amap/mapcore/FPoint;->y:F

    .line 169
    iget-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->clipMapRect:[Lcom/autonavi/base/amap/mapcore/FPoint;

    aget-object v0, v0, v1

    iget-object v5, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->left:I

    sub-int/2addr v5, p1

    int-to-float p1, v5

    iput p1, v0, Lcom/autonavi/base/amap/mapcore/FPoint;->x:F

    .line 170
    iget-object p1, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->clipMapRect:[Lcom/autonavi/base/amap/mapcore/FPoint;

    aget-object p1, p1, v1

    iget-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v0, p2

    int-to-float p2, v0

    iput p2, p1, Lcom/autonavi/base/amap/mapcore/FPoint;->y:F

    .line 173
    :cond_1
    iget-object p1, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->jniClipRect:[I

    if-nez p1, :cond_2

    .line 174
    iget-object p1, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->clipMapRect:[Lcom/autonavi/base/amap/mapcore/FPoint;

    array-length p1, p1

    mul-int/lit8 p1, p1, 0x2

    new-array p1, p1, [I

    iput-object p1, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->jniClipRect:[I

    .line 177
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->clipMapRect:[Lcom/autonavi/base/amap/mapcore/FPoint;

    array-length p2, p1

    if-ge v2, p2, :cond_3

    .line 178
    iget-object p2, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->jniClipRect:[I

    mul-int/lit8 v0, v2, 0x2

    aget-object p1, p1, v2

    iget p1, p1, Lcom/autonavi/base/amap/mapcore/FPoint;->x:F

    float-to-int p1, p1

    aput p1, p2, v0

    .line 179
    iget-object p1, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->jniClipRect:[I

    add-int/2addr v0, v4

    iget-object p2, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->clipMapRect:[Lcom/autonavi/base/amap/mapcore/FPoint;

    aget-object p2, p2, v2

    iget p2, p2, Lcom/autonavi/base/amap/mapcore/FPoint;->y:F

    float-to-int p2, p2

    aput p2, p1, v0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method private updateClipRect()V
    .locals 6

    .line 126
    iget-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->clipRect:[Lcom/autonavi/amap/mapcore/IPoint;

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/autonavi/amap/mapcore/IPoint;

    .line 127
    iput-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->clipRect:[Lcom/autonavi/amap/mapcore/IPoint;

    .line 128
    invoke-static {v4, v4}, Lcom/autonavi/amap/mapcore/IPoint;->obtain(II)Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v5

    aput-object v5, v0, v4

    .line 129
    iget-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->clipRect:[Lcom/autonavi/amap/mapcore/IPoint;

    invoke-static {v4, v4}, Lcom/autonavi/amap/mapcore/IPoint;->obtain(II)Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v5

    aput-object v5, v0, v3

    .line 130
    iget-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->clipRect:[Lcom/autonavi/amap/mapcore/IPoint;

    invoke-static {v4, v4}, Lcom/autonavi/amap/mapcore/IPoint;->obtain(II)Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v5

    aput-object v5, v0, v2

    .line 131
    iget-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->clipRect:[Lcom/autonavi/amap/mapcore/IPoint;

    invoke-static {v4, v4}, Lcom/autonavi/amap/mapcore/IPoint;->obtain(II)Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v5

    aput-object v5, v0, v1

    .line 134
    :cond_0
    iget-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    if-eqz v0, :cond_1

    .line 135
    iget-object v5, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->clipRect:[Lcom/autonavi/amap/mapcore/IPoint;

    aget-object v5, v5, v4

    iget v0, v0, Landroid/graphics/Rect;->left:I

    iput v0, v5, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    .line 136
    iget-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->clipRect:[Lcom/autonavi/amap/mapcore/IPoint;

    aget-object v0, v0, v4

    iget-object v4, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->top:I

    iput v4, v0, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    .line 138
    iget-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->clipRect:[Lcom/autonavi/amap/mapcore/IPoint;

    aget-object v0, v0, v3

    iget-object v4, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->right:I

    iput v4, v0, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    .line 139
    iget-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->clipRect:[Lcom/autonavi/amap/mapcore/IPoint;

    aget-object v0, v0, v3

    iget-object v3, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->top:I

    iput v3, v0, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    .line 141
    iget-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->clipRect:[Lcom/autonavi/amap/mapcore/IPoint;

    aget-object v0, v0, v2

    iget-object v3, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->right:I

    iput v3, v0, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    .line 142
    iget-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->clipRect:[Lcom/autonavi/amap/mapcore/IPoint;

    aget-object v0, v0, v2

    iget-object v2, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    iput v2, v0, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    .line 144
    iget-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->clipRect:[Lcom/autonavi/amap/mapcore/IPoint;

    aget-object v0, v0, v1

    iget-object v2, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->left:I

    iput v2, v0, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    .line 145
    iget-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->clipRect:[Lcom/autonavi/amap/mapcore/IPoint;

    aget-object v0, v0, v1

    iget-object v1, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    iput v1, v0, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    :cond_1
    return-void
.end method


# virtual methods
.method public contains(II)Z
    .locals 4

    .line 202
    iget-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    if-eqz v0, :cond_2

    .line 203
    invoke-virtual {v0, p1, p2}, Landroid/graphics/Rect;->contains(II)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 209
    :cond_0
    iget v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->beyond180Mode:I

    if-eqz v0, :cond_2

    .line 210
    iget-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    const/high16 v2, 0x10000000

    sub-int v3, p1, v2

    invoke-virtual {v0, v3, p2}, Landroid/graphics/Rect;->contains(II)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 215
    :cond_1
    iget-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    add-int/2addr p1, v2

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Rect;->contains(II)Z

    move-result p1

    if-eqz p1, :cond_2

    return v1

    :cond_2
    const/4 p1, 0x0

    return p1
.end method

.method public contains(Landroid/graphics/Rect;)Z
    .locals 1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 243
    :cond_0
    iget-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    invoke-virtual {v0, p1}, Landroid/graphics/Rect;->contains(Landroid/graphics/Rect;)Z

    move-result p1

    return p1
.end method

.method public contains(Lcom/autonavi/amap/mapcore/IPoint;)Z
    .locals 1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 232
    :cond_0
    iget v0, p1, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    iget p1, p1, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    invoke-virtual {p0, v0, p1}, Lcom/autonavi/base/amap/mapcore/Rectangle;->contains(II)Z

    move-result p1

    return p1
.end method

.method public getBeyond180Mode()I
    .locals 1

    .line 50
    iget v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->beyond180Mode:I

    return v0
.end method

.method public getClipMapRect()[Lcom/autonavi/base/amap/mapcore/FPoint;
    .locals 1

    .line 194
    iget-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->clipMapRect:[Lcom/autonavi/base/amap/mapcore/FPoint;

    return-object v0
.end method

.method public getClipRect()[Lcom/autonavi/amap/mapcore/IPoint;
    .locals 1

    .line 189
    iget-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->clipRect:[Lcom/autonavi/amap/mapcore/IPoint;

    return-object v0
.end method

.method public getRect()Landroid/graphics/Rect;
    .locals 1

    .line 185
    iget-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    return-object v0
.end method

.method public isOverlap(IIII)Z
    .locals 3

    .line 270
    iget-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 273
    :cond_0
    iget v0, v0, Landroid/graphics/Rect;->left:I

    iget-object v2, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    add-int/2addr v0, v2

    if-le v0, p1, :cond_1

    add-int/2addr p1, p3

    iget-object p3, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    iget p3, p3, Landroid/graphics/Rect;->left:I

    if-le p1, p3, :cond_1

    iget-object p1, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->top:I

    iget-object p3, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    .line 275
    invoke-virtual {p3}, Landroid/graphics/Rect;->height()I

    move-result p3

    add-int/2addr p1, p3

    if-le p1, p2, :cond_1

    add-int/2addr p2, p4

    iget-object p1, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->top:I

    if-le p2, p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    return v1
.end method

.method public isOverlap(Landroid/graphics/Rect;)Z
    .locals 3

    .line 254
    iget-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 257
    :cond_0
    iget v0, v0, Landroid/graphics/Rect;->left:I

    iget-object v2, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    add-int/2addr v0, v2

    iget v2, p1, Landroid/graphics/Rect;->left:I

    if-le v0, v2, :cond_1

    iget v0, p1, Landroid/graphics/Rect;->left:I

    .line 258
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v2

    add-int/2addr v0, v2

    iget-object v2, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->left:I

    if-le v0, v2, :cond_1

    iget-object v0, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    iget-object v2, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    .line 259
    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    add-int/2addr v0, v2

    iget v2, p1, Landroid/graphics/Rect;->top:I

    if-le v0, v2, :cond_1

    iget v0, p1, Landroid/graphics/Rect;->top:I

    .line 260
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    add-int/2addr v0, p1

    iget-object p1, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->top:I

    if-le v0, p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    :goto_0
    return v1
.end method

.method public updateRect(Landroid/graphics/Rect;II)V
    .locals 2

    if-eqz p1, :cond_2

    .line 102
    iput-object p1, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    .line 106
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    neg-int v0, v0

    div-int/lit8 v0, v0, 0x8

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v1

    neg-int v1, v1

    div-int/lit8 v1, v1, 0x8

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Rect;->inset(II)V

    .line 112
    iget-object p1, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->left:I

    int-to-float p1, p1

    const v0, 0x47c35000    # 100000.0f

    div-float/2addr p1, v0

    iget-object v1, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->right:I

    int-to-float v1, v1

    div-float/2addr v1, v0

    mul-float p1, p1, v1

    const/4 v0, 0x0

    cmpg-float p1, p1, v0

    if-gez p1, :cond_0

    const/4 p1, -0x1

    .line 113
    iput p1, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->beyond180Mode:I

    goto :goto_0

    .line 114
    :cond_0
    iget-object p1, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->rect:Landroid/graphics/Rect;

    iget p1, p1, Landroid/graphics/Rect;->right:I

    const/high16 v0, 0x10000000

    if-le p1, v0, :cond_1

    const/4 p1, 0x1

    .line 115
    iput p1, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->beyond180Mode:I

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 117
    iput p1, p0, Lcom/autonavi/base/amap/mapcore/Rectangle;->beyond180Mode:I

    .line 120
    :goto_0
    invoke-direct {p0}, Lcom/autonavi/base/amap/mapcore/Rectangle;->updateClipRect()V

    .line 121
    invoke-direct {p0, p2, p3}, Lcom/autonavi/base/amap/mapcore/Rectangle;->updateClipMapRect(II)V

    :cond_2
    return-void
.end method

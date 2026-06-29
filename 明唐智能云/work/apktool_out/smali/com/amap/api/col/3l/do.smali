.class public final Lcom/amap/api/col/3l/do;
.super Ljava/lang/Object;
.source "PureScreenCheckTool.java"


# static fields
.field private static a:Z = false

.field private static b:Z = false

.field private static c:Z = false


# instance fields
.field private d:Z

.field private e:I

.field private f:I


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 57
    iput-boolean v0, p0, Lcom/amap/api/col/3l/do;->d:Z

    .line 61
    iput v0, p0, Lcom/amap/api/col/3l/do;->e:I

    const/16 v0, 0x14

    .line 66
    iput v0, p0, Lcom/amap/api/col/3l/do;->f:I

    return-void
.end method

.method public static a(Z)V
    .locals 0

    .line 43
    sput-boolean p0, Lcom/amap/api/col/3l/do;->a:Z

    return-void
.end method

.method public static a()Z
    .locals 1

    .line 51
    sget-boolean v0, Lcom/amap/api/col/3l/do;->a:Z

    return v0
.end method

.method public static b(Z)V
    .locals 0

    .line 73
    sput-boolean p0, Lcom/amap/api/col/3l/do;->b:Z

    return-void
.end method

.method public static b()Z
    .locals 1

    .line 81
    sget-boolean v0, Lcom/amap/api/col/3l/do;->b:Z

    return v0
.end method

.method public static c(Z)V
    .locals 0

    .line 89
    sput-boolean p0, Lcom/amap/api/col/3l/do;->c:Z

    return-void
.end method

.method public static c()Z
    .locals 1

    .line 97
    sget-boolean v0, Lcom/amap/api/col/3l/do;->c:Z

    return v0
.end method

.method public static g()V
    .locals 3

    .line 189
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "BlackScreen"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    const-string v1, "PureScreenCheckTool"

    const-string v2, "uploadInfo"

    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final a(Landroid/graphics/Bitmap;)Z
    .locals 11

    const/4 v0, 0x1

    if-eqz p1, :cond_4

    .line 137
    :try_start_0
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    .line 138
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v3, v1

    const/high16 v4, 0x40800000    # 4.0f

    div-float/2addr v3, v4

    float-to-int v3, v3

    const/4 v5, -0x1

    const/4 v6, -0x1

    :goto_0
    int-to-float v7, v3

    mul-int/lit8 v8, v1, 0x3

    int-to-float v8, v8

    div-float/2addr v8, v4

    cmpg-float v7, v7, v8

    if-gez v7, :cond_4

    int-to-float v7, v2

    div-float/2addr v7, v4

    float-to-int v7, v7

    :goto_1
    int-to-float v8, v7

    mul-int/lit8 v9, v2, 0x3

    int-to-float v9, v9

    div-float/2addr v9, v4

    cmpg-float v8, v8, v9

    if-gez v8, :cond_3

    .line 145
    invoke-virtual {p1, v3, v7}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v6, v5, :cond_0

    move v6, v8

    :cond_0
    const/4 v9, 0x0

    if-eq v8, v6, :cond_1

    .line 175
    iput-boolean v0, p0, Lcom/amap/api/col/3l/do;->d:Z

    return v9

    :cond_1
    const/high16 v10, -0x1000000

    if-eq v8, v10, :cond_2

    iput-boolean v0, p0, Lcom/amap/api/col/3l/do;->d:Z

    return v9

    :cond_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catchall_0
    move-exception p1

    :try_start_1
    const-string v1, "AMapdelegate"

    const-string v2, "checkBlackScreen"

    .line 173
    invoke-static {p1, v1, v2}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    .line 175
    iput-boolean v0, p0, Lcom/amap/api/col/3l/do;->d:Z

    .line 176
    throw p1

    .line 175
    :cond_4
    :goto_2
    iput-boolean v0, p0, Lcom/amap/api/col/3l/do;->d:Z

    return v0
.end method

.method public final d()Z
    .locals 1

    .line 106
    iget-boolean v0, p0, Lcom/amap/api/col/3l/do;->d:Z

    return v0
.end method

.method public final e()V
    .locals 1

    .line 114
    iget v0, p0, Lcom/amap/api/col/3l/do;->e:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/amap/api/col/3l/do;->e:I

    return-void
.end method

.method public final f()Z
    .locals 2

    .line 119
    iget v0, p0, Lcom/amap/api/col/3l/do;->e:I

    iget v1, p0, Lcom/amap/api/col/3l/do;->f:I

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

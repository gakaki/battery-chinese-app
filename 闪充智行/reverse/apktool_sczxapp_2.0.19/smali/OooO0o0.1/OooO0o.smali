.class public abstract LOooO0o0/OooO0o;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static OooO00o(Landroid/content/Context;)Landroid/util/Size;
    .locals 10

    .line 1
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget v0, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget p0, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const/4 v1, 0x1

    aput-object v2, v3, v1

    const-string v1, "displayMetrics:%d x %d"

    invoke-static {v1, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "======"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/high16 v1, 0x40800000    # 4.0f

    const/high16 v3, 0x40400000    # 3.0f

    const/high16 v4, 0x41100000    # 9.0f

    const-wide v5, 0x3fe6666666666666L    # 0.7

    const/16 v7, 0x438

    if-ge v0, p0, :cond_1

    invoke-static {v0, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    int-to-float v0, v0

    int-to-float p0, p0

    div-float/2addr v0, p0

    float-to-double v8, v0

    cmpl-double p0, v8, v5

    if-lez p0, :cond_0

    new-instance p0, Landroid/util/Size;

    int-to-float v0, v7

    div-float/2addr v0, v3

    mul-float v0, v0, v1

    float-to-int v0, v0

    invoke-direct {p0, v7, v0}, Landroid/util/Size;-><init>(II)V

    goto :goto_0

    :cond_0
    new-instance p0, Landroid/util/Size;

    int-to-float v0, v7

    div-float/2addr v0, v4

    const/high16 v1, 0x41800000    # 16.0f

    mul-float v0, v0, v1

    float-to-int v0, v0

    invoke-direct {p0, v7, v0}, Landroid/util/Size;-><init>(II)V

    goto :goto_0

    :cond_1
    invoke-static {p0, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    int-to-float p0, p0

    int-to-float v0, v0

    div-float/2addr p0, v0

    float-to-double v8, p0

    cmpl-double p0, v8, v5

    if-lez p0, :cond_2

    new-instance p0, Landroid/util/Size;

    int-to-float v0, v7

    div-float/2addr v0, v3

    mul-float v0, v0, v1

    float-to-int v0, v0

    invoke-direct {p0, v0, v7}, Landroid/util/Size;-><init>(II)V

    goto :goto_0

    :cond_2
    new-instance p0, Landroid/util/Size;

    int-to-float v0, v7

    div-float/2addr v0, v4

    float-to-double v0, v0

    const-wide/high16 v3, 0x4030000000000000L    # 16.0

    mul-double v0, v0, v3

    double-to-int v0, v0

    invoke-direct {p0, v0, v7}, Landroid/util/Size;-><init>(II)V

    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mTargetSize:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/util/Size;->getWidth()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Landroid/util/Size;->getHeight()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0
.end method

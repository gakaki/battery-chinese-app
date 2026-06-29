.class public final Lcom/amap/api/col/3sl/mr;
.super Lcom/amap/api/col/3sl/od;
.source "RootTUploadData.java"


# direct methods
.method private static a(Lcom/amap/api/col/3sl/oc;)I
    .locals 0

    .line 51
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/oc;->b()I

    move-result p0

    return p0
.end method

.method public static a(Lcom/amap/api/col/3sl/oc;III)I
    .locals 1

    const/4 v0, 0x3

    .line 33
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/oc;->b(I)V

    .line 34
    invoke-static {p0, p3}, Lcom/amap/api/col/3sl/mr;->c(Lcom/amap/api/col/3sl/oc;I)V

    .line 35
    invoke-static {p0, p2}, Lcom/amap/api/col/3sl/mr;->b(Lcom/amap/api/col/3sl/oc;I)V

    .line 36
    invoke-static {p0, p1}, Lcom/amap/api/col/3sl/mr;->a(Lcom/amap/api/col/3sl/oc;I)V

    .line 37
    invoke-static {p0}, Lcom/amap/api/col/3sl/mr;->a(Lcom/amap/api/col/3sl/oc;)I

    move-result p0

    return p0
.end method

.method public static a(Lcom/amap/api/col/3sl/oc;[B)I
    .locals 2

    .line 42
    array-length v0, p1

    const/4 v1, 0x1

    invoke-virtual {p0, v1, v0, v1}, Lcom/amap/api/col/3sl/oc;->a(III)V

    array-length v0, p1

    sub-int/2addr v0, v1

    :goto_0
    if-ltz v0, :cond_0

    aget-byte v1, p1, v0

    invoke-virtual {p0, v1}, Lcom/amap/api/col/3sl/oc;->a(B)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/oc;->a()I

    move-result p0

    return p0
.end method

.method public static a(Lcom/amap/api/col/3sl/oc;[I)I
    .locals 2

    const/4 v0, 0x4

    .line 48
    array-length v1, p1

    invoke-virtual {p0, v0, v1, v0}, Lcom/amap/api/col/3sl/oc;->a(III)V

    array-length v0, p1

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_0

    aget v1, p1, v0

    invoke-virtual {p0, v1}, Lcom/amap/api/col/3sl/oc;->a(I)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/oc;->a()I

    move-result p0

    return p0
.end method

.method private static a(Lcom/amap/api/col/3sl/oc;I)V
    .locals 1

    const/4 v0, 0x0

    .line 41
    invoke-virtual {p0, v0, p1}, Lcom/amap/api/col/3sl/oc;->b(II)V

    return-void
.end method

.method public static b(Lcom/amap/api/col/3sl/oc;[B)I
    .locals 2

    .line 45
    array-length v0, p1

    const/4 v1, 0x1

    invoke-virtual {p0, v1, v0, v1}, Lcom/amap/api/col/3sl/oc;->a(III)V

    array-length v0, p1

    sub-int/2addr v0, v1

    :goto_0
    if-ltz v0, :cond_0

    aget-byte v1, p1, v0

    invoke-virtual {p0, v1}, Lcom/amap/api/col/3sl/oc;->a(B)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/oc;->a()I

    move-result p0

    return p0
.end method

.method private static b(Lcom/amap/api/col/3sl/oc;I)V
    .locals 1

    const/4 v0, 0x1

    .line 44
    invoke-virtual {p0, v0, p1}, Lcom/amap/api/col/3sl/oc;->b(II)V

    return-void
.end method

.method private static c(Lcom/amap/api/col/3sl/oc;I)V
    .locals 1

    const/4 v0, 0x2

    .line 47
    invoke-virtual {p0, v0, p1}, Lcom/amap/api/col/3sl/oc;->b(II)V

    return-void
.end method

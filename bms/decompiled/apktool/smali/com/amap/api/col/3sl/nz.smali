.class public Lcom/amap/api/col/3sl/nz;
.super Ljava/lang/Object;
.source "Base64.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3sl/nz$b;,
        Lcom/amap/api/col/3sl/nz$a;
    }
.end annotation


# static fields
.field static final synthetic a:Z = true


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 732
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a([B)[B
    .locals 1

    .line 128
    array-length v0, p0

    invoke-static {p0, v0}, Lcom/amap/api/col/3sl/nz;->a([BI)[B

    move-result-object p0

    return-object p0
.end method

.method private static a([BI)[B
    .locals 2

    .line 150
    new-instance v0, Lcom/amap/api/col/3sl/nz$b;

    mul-int/lit8 v1, p1, 0x3

    div-int/lit8 v1, v1, 0x4

    new-array v1, v1, [B

    invoke-direct {v0, v1}, Lcom/amap/api/col/3sl/nz$b;-><init>([B)V

    .line 152
    invoke-virtual {v0, p0, p1}, Lcom/amap/api/col/3sl/nz$b;->a([BI)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 157
    iget p0, v0, Lcom/amap/api/col/3sl/nz$b;->b:I

    iget-object p1, v0, Lcom/amap/api/col/3sl/nz$b;->a:[B

    array-length p1, p1

    if-ne p0, p1, :cond_0

    .line 158
    iget-object p0, v0, Lcom/amap/api/col/3sl/nz$b;->a:[B

    return-object p0

    .line 163
    :cond_0
    iget p0, v0, Lcom/amap/api/col/3sl/nz$b;->b:I

    new-array p0, p0, [B

    .line 164
    iget-object p1, v0, Lcom/amap/api/col/3sl/nz$b;->a:[B

    iget v0, v0, Lcom/amap/api/col/3sl/nz$b;->b:I

    const/4 v1, 0x0

    invoke-static {p1, v1, p0, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p0

    .line 153
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "bad base-64"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

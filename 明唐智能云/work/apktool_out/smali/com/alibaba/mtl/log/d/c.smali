.class public Lcom/alibaba/mtl/log/d/c;
.super Ljava/lang/Object;
.source "Base64.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/alibaba/mtl/log/d/c$c;,
        Lcom/alibaba/mtl/log/d/c$b;,
        Lcom/alibaba/mtl/log/d/c$a;
    }
.end annotation


# static fields
.field static final synthetic J:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 30
    const-class v0, Lcom/alibaba/mtl/log/d/c;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    sput-boolean v0, Lcom/alibaba/mtl/log/d/c;->J:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 747
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static decode([BI)[B
    .locals 2

    .line 139
    array-length v0, p0

    const/4 v1, 0x0

    invoke-static {p0, v1, v0, p1}, Lcom/alibaba/mtl/log/d/c;->decode([BIII)[B

    move-result-object p0

    return-object p0
.end method

.method public static decode([BIII)[B
    .locals 2

    .line 161
    new-instance v0, Lcom/alibaba/mtl/log/d/c$b;

    mul-int/lit8 v1, p2, 0x3

    div-int/lit8 v1, v1, 0x4

    new-array v1, v1, [B

    invoke-direct {v0, p3, v1}, Lcom/alibaba/mtl/log/d/c$b;-><init>(I[B)V

    const/4 p3, 0x1

    .line 163
    invoke-virtual {v0, p0, p1, p2, p3}, Lcom/alibaba/mtl/log/d/c$b;->process([BIIZ)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 168
    iget p0, v0, Lcom/alibaba/mtl/log/d/c$b;->op:I

    iget-object p1, v0, Lcom/alibaba/mtl/log/d/c$b;->output:[B

    array-length p1, p1

    if-ne p0, p1, :cond_0

    .line 169
    iget-object p0, v0, Lcom/alibaba/mtl/log/d/c$b;->output:[B

    return-object p0

    .line 174
    :cond_0
    iget p0, v0, Lcom/alibaba/mtl/log/d/c$b;->op:I

    new-array p0, p0, [B

    .line 175
    iget-object p1, v0, Lcom/alibaba/mtl/log/d/c$b;->output:[B

    iget p2, v0, Lcom/alibaba/mtl/log/d/c$b;->op:I

    const/4 p3, 0x0

    invoke-static {p1, p3, p0, p3, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p0

    .line 164
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "bad base-64"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static encode([BI)[B
    .locals 2

    .line 499
    array-length v0, p0

    const/4 v1, 0x0

    invoke-static {p0, v1, v0, p1}, Lcom/alibaba/mtl/log/d/c;->encode([BIII)[B

    move-result-object p0

    return-object p0
.end method

.method public static encode([BIII)[B
    .locals 5

    .line 515
    new-instance v0, Lcom/alibaba/mtl/log/d/c$c;

    const/4 v1, 0x0

    invoke-direct {v0, p3, v1}, Lcom/alibaba/mtl/log/d/c$c;-><init>(I[B)V

    .line 518
    div-int/lit8 p3, p2, 0x3

    mul-int/lit8 p3, p3, 0x4

    .line 521
    iget-boolean v1, v0, Lcom/alibaba/mtl/log/d/c$c;->do_padding:Z

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    .line 522
    rem-int/lit8 v1, p2, 0x3

    if-lez v1, :cond_3

    add-int/lit8 p3, p3, 0x4

    goto :goto_0

    .line 526
    :cond_0
    rem-int/lit8 v1, p2, 0x3

    if-eq v1, v3, :cond_2

    if-eq v1, v2, :cond_1

    goto :goto_0

    :cond_1
    add-int/lit8 p3, p3, 0x3

    goto :goto_0

    :cond_2
    add-int/lit8 p3, p3, 0x2

    .line 534
    :cond_3
    :goto_0
    iget-boolean v1, v0, Lcom/alibaba/mtl/log/d/c$c;->do_newline:Z

    if-eqz v1, :cond_5

    if-lez p2, :cond_5

    add-int/lit8 v1, p2, -0x1

    .line 535
    div-int/lit8 v1, v1, 0x39

    add-int/2addr v1, v3

    iget-boolean v4, v0, Lcom/alibaba/mtl/log/d/c$c;->do_cr:Z

    if-eqz v4, :cond_4

    goto :goto_1

    :cond_4
    const/4 v2, 0x1

    :goto_1
    mul-int v1, v1, v2

    add-int/2addr p3, v1

    .line 539
    :cond_5
    new-array v1, p3, [B

    iput-object v1, v0, Lcom/alibaba/mtl/log/d/c$c;->output:[B

    .line 540
    invoke-virtual {v0, p0, p1, p2, v3}, Lcom/alibaba/mtl/log/d/c$c;->process([BIIZ)Z

    .line 542
    sget-boolean p0, Lcom/alibaba/mtl/log/d/c;->J:Z

    if-nez p0, :cond_7

    iget p0, v0, Lcom/alibaba/mtl/log/d/c$c;->op:I

    if-ne p0, p3, :cond_6

    goto :goto_2

    :cond_6
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0}, Ljava/lang/AssertionError;-><init>()V

    throw p0

    .line 544
    :cond_7
    :goto_2
    iget-object p0, v0, Lcom/alibaba/mtl/log/d/c$c;->output:[B

    return-object p0
.end method

.method public static encodeToString([BI)Ljava/lang/String;
    .locals 1

    .line 461
    :try_start_0
    new-instance v0, Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/alibaba/mtl/log/d/c;->encode([BI)[B

    move-result-object p0

    const-string p1, "US-ASCII"

    invoke-direct {v0, p0, p1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p0

    .line 464
    new-instance p1, Ljava/lang/AssertionError;

    invoke-direct {p1, p0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p1
.end method

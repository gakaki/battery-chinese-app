.class public Lc/t/m/g/e5;
.super Ljava/lang/Object;
.source "TML"


# instance fields
.field public a:Lc/t/m/g/g4;

.field public b:Ljava/lang/String;

.field public c:Ljava/lang/String;

.field public d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Lc/t/m/g/g4;

    invoke-direct {v0}, Lc/t/m/g/g4;-><init>()V

    iput-object v0, p0, Lc/t/m/g/e5;->a:Lc/t/m/g/g4;

    const-string v0, ""

    .line 3
    iput-object v0, p0, Lc/t/m/g/e5;->b:Ljava/lang/String;

    .line 9
    iput-object p1, p0, Lc/t/m/g/e5;->c:Ljava/lang/String;

    .line 10
    iput-object p2, p0, Lc/t/m/g/e5;->d:Ljava/lang/String;

    .line 11
    invoke-virtual {p0}, Lc/t/m/g/e5;->a()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 2

    .line 1
    iget-object v0, p0, Lc/t/m/g/e5;->d:Ljava/lang/String;

    .line 2
    invoke-static {v0}, Lc/t/m/g/s3;->a(Ljava/lang/String;)[B

    move-result-object v0

    .line 3
    iget-object v1, p0, Lc/t/m/g/e5;->c:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lc/t/m/g/e5;->a([BLjava/lang/String;)V

    return-void
.end method

.method public a(Ljava/io/ByteArrayOutputStream;[B[B)V
    .locals 2

    .line 22
    array-length v0, p3

    const/16 v1, 0x40

    if-gt v0, v1, :cond_1

    .line 26
    :try_start_0
    invoke-static {p2}, Lc/t/m/g/b5;->a([B)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 29
    :cond_0
    iget-object v0, p0, Lc/t/m/g/e5;->b:Ljava/lang/String;

    const-string v1, "UTF-8"

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 31
    iget-object v0, p0, Lc/t/m/g/e5;->a:Lc/t/m/g/g4;

    invoke-virtual {v0, p1, p3}, Lc/t/m/g/g4;->a(Ljava/io/ByteArrayOutputStream;[B)V

    .line 32
    invoke-static {p2, p3, p3}, Lc/t/m/g/e4;->b([B[B[B)[B

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/ByteArrayOutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string p2, "RsaAes"

    const-string p3, "encrypt error."

    .line 34
    invoke-static {p2, p3, p1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    .line 35
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "pwdAesBytes only support length [16/32/64]."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a([BLjava/lang/String;)V
    .locals 2

    .line 4
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_1

    invoke-static {p1}, Lc/t/m/g/b5;->a([B)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 7
    :cond_0
    iput-object p2, p0, Lc/t/m/g/e5;->b:Ljava/lang/String;

    .line 8
    iget-object p2, p0, Lc/t/m/g/e5;->a:Lc/t/m/g/g4;

    invoke-virtual {p2, p1}, Lc/t/m/g/g4;->a([B)V

    return-void

    .line 9
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lc/t/m/g/e5;->a()V

    return-void
.end method

.method public a([B[B)[B
    .locals 1

    const/4 v0, 0x0

    .line 10
    invoke-virtual {p0, p1, p2, v0}, Lc/t/m/g/e5;->a([B[BZ)[B

    move-result-object p1

    return-object p1
.end method

.method public a([B[BZ)[B
    .locals 1

    .line 11
    invoke-static {p1}, Lc/t/m/g/b5;->a([B)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 12
    sget-object p1, Lc/t/m/g/r3;->a:[B

    return-object p1

    :cond_0
    if-eqz p3, :cond_1

    .line 16
    invoke-static {p1}, Lc/t/m/g/y3;->a([B)[B

    move-result-object p1

    .line 19
    :cond_1
    new-instance p3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 20
    invoke-virtual {p0, p3, p1, p2}, Lc/t/m/g/e5;->a(Ljava/io/ByteArrayOutputStream;[B[B)V

    .line 21
    invoke-virtual {p3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    return-object p1
.end method

.class public Lcom/amap/api/col/3sl/oc;
.super Ljava/lang/Object;
.source "FlatBufferBuilder.java"


# static fields
.field static final c:Ljava/nio/charset/Charset;

.field static final synthetic p:Z = true


# instance fields
.field a:Ljava/nio/ByteBuffer;

.field b:I

.field d:I

.field e:[I

.field f:I

.field g:Z

.field h:Z

.field i:I

.field j:[I

.field k:I

.field l:I

.field m:Z

.field n:Ljava/nio/charset/CharsetEncoder;

.field o:Ljava/nio/ByteBuffer;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "UTF-8"

    .line 44
    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Lcom/amap/api/col/3sl/oc;->c:Ljava/nio/charset/Charset;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/amap/api/col/3sl/oc;->d:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/amap/api/col/3sl/oc;->e:[I

    const/4 v0, 0x0

    iput v0, p0, Lcom/amap/api/col/3sl/oc;->f:I

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/oc;->g:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/oc;->h:Z

    const/16 v1, 0x10

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/amap/api/col/3sl/oc;->j:[I

    iput v0, p0, Lcom/amap/api/col/3sl/oc;->k:I

    iput v0, p0, Lcom/amap/api/col/3sl/oc;->l:I

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/oc;->m:Z

    sget-object v0, Lcom/amap/api/col/3sl/oc;->c:Ljava/nio/charset/Charset;

    .line 55
    invoke-virtual {v0}, Ljava/nio/charset/Charset;->newEncoder()Ljava/nio/charset/CharsetEncoder;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/oc;->n:Ljava/nio/charset/CharsetEncoder;

    const/16 v0, 0x400

    iput v0, p0, Lcom/amap/api/col/3sl/oc;->b:I

    .line 67
    invoke-static {v0}, Lcom/amap/api/col/3sl/oc;->d(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/oc;->a:Ljava/nio/ByteBuffer;

    return-void
.end method

.method public constructor <init>(Ljava/nio/ByteBuffer;)V
    .locals 2

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/amap/api/col/3sl/oc;->d:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/amap/api/col/3sl/oc;->e:[I

    const/4 v0, 0x0

    iput v0, p0, Lcom/amap/api/col/3sl/oc;->f:I

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/oc;->g:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/oc;->h:Z

    const/16 v1, 0x10

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/amap/api/col/3sl/oc;->j:[I

    iput v0, p0, Lcom/amap/api/col/3sl/oc;->k:I

    iput v0, p0, Lcom/amap/api/col/3sl/oc;->l:I

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/oc;->m:Z

    sget-object v0, Lcom/amap/api/col/3sl/oc;->c:Ljava/nio/charset/Charset;

    .line 55
    invoke-virtual {v0}, Ljava/nio/charset/Charset;->newEncoder()Ljava/nio/charset/CharsetEncoder;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/oc;->n:Ljava/nio/charset/CharsetEncoder;

    .line 85
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/oc;->a(Ljava/nio/ByteBuffer;)Lcom/amap/api/col/3sl/oc;

    return-void
.end method

.method private a(J)V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/oc;->a:Ljava/nio/ByteBuffer;

    iget v1, p0, Lcom/amap/api/col/3sl/oc;->b:I

    add-int/lit8 v1, v1, -0x8

    iput v1, p0, Lcom/amap/api/col/3sl/oc;->b:I

    .line 225
    invoke-virtual {v0, v1, p1, p2}, Ljava/nio/ByteBuffer;->putLong(IJ)Ljava/nio/ByteBuffer;

    return-void
.end method

.method private a(S)V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/oc;->a:Ljava/nio/ByteBuffer;

    iget v1, p0, Lcom/amap/api/col/3sl/oc;->b:I

    add-int/lit8 v1, v1, -0x2

    iput v1, p0, Lcom/amap/api/col/3sl/oc;->b:I

    .line 209
    invoke-virtual {v0, v1, p1}, Ljava/nio/ByteBuffer;->putShort(IS)Ljava/nio/ByteBuffer;

    return-void
.end method

.method private static b(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    .locals 3

    .line 133
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    const/high16 v1, -0x40000000    # -2.0f

    and-int/2addr v1, v0

    if-nez v1, :cond_0

    shl-int/lit8 v1, v0, 0x1

    const/4 v2, 0x0

    .line 137
    invoke-virtual {p0, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 138
    invoke-static {v1}, Lcom/amap/api/col/3sl/oc;->d(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    sub-int/2addr v1, v0

    .line 139
    invoke-virtual {v2, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 140
    invoke-virtual {v2, p0}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    return-object v2

    .line 135
    :cond_0
    new-instance p0, Ljava/lang/AssertionError;

    const-string v0, "FlatBuffers: cannot grow buffer beyond 2 gigabytes."

    invoke-direct {p0, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0
.end method

.method private b(B)V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/oc;->a:Ljava/nio/ByteBuffer;

    iget v1, p0, Lcom/amap/api/col/3sl/oc;->b:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/amap/api/col/3sl/oc;->b:I

    .line 201
    invoke-virtual {v0, v1, p1}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    return-void
.end method

.method private b(J)V
    .locals 2

    const/16 v0, 0x8

    const/4 v1, 0x0

    .line 277
    invoke-direct {p0, v0, v1}, Lcom/amap/api/col/3sl/oc;->c(II)V

    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3sl/oc;->a(J)V

    return-void
.end method

.method private b(S)V
    .locals 2

    const/4 v0, 0x2

    const/4 v1, 0x0

    .line 263
    invoke-direct {p0, v0, v1}, Lcom/amap/api/col/3sl/oc;->c(II)V

    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/oc;->a(S)V

    return-void
.end method

.method private b(Z)V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/oc;->a:Ljava/nio/ByteBuffer;

    iget v1, p0, Lcom/amap/api/col/3sl/oc;->b:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/amap/api/col/3sl/oc;->b:I

    int-to-byte p1, p1

    .line 193
    invoke-virtual {v0, v1, p1}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    return-void
.end method

.method private c(Ljava/nio/ByteBuffer;)I
    .locals 3

    .line 457
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    const/4 v1, 0x0

    .line 458
    invoke-virtual {p0, v1}, Lcom/amap/api/col/3sl/oc;->a(B)V

    const/4 v1, 0x1

    .line 459
    invoke-virtual {p0, v1, v0, v1}, Lcom/amap/api/col/3sl/oc;->a(III)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/oc;->a:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/amap/api/col/3sl/oc;->b:I

    sub-int/2addr v2, v0

    iput v2, p0, Lcom/amap/api/col/3sl/oc;->b:I

    .line 460
    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v0, p0, Lcom/amap/api/col/3sl/oc;->a:Ljava/nio/ByteBuffer;

    .line 461
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 462
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/oc;->a()I

    move-result p1

    return p1
.end method

.method private c(II)V
    .locals 4

    iget v0, p0, Lcom/amap/api/col/3sl/oc;->d:I

    if-le p1, v0, :cond_0

    iput p1, p0, Lcom/amap/api/col/3sl/oc;->d:I

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/oc;->a:Ljava/nio/ByteBuffer;

    .line 177
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    iget v1, p0, Lcom/amap/api/col/3sl/oc;->b:I

    sub-int/2addr v0, v1

    add-int/2addr v0, p2

    xor-int/lit8 v0, v0, -0x1

    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v1, p1, -0x1

    and-int/2addr v0, v1

    :goto_0
    iget v1, p0, Lcom/amap/api/col/3sl/oc;->b:I

    add-int v2, v0, p1

    add-int/2addr v2, p2

    if-ge v1, v2, :cond_1

    iget-object v1, p0, Lcom/amap/api/col/3sl/oc;->a:Ljava/nio/ByteBuffer;

    .line 180
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/oc;->a:Ljava/nio/ByteBuffer;

    .line 181
    invoke-static {v2}, Lcom/amap/api/col/3sl/oc;->b(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v2

    iput-object v2, p0, Lcom/amap/api/col/3sl/oc;->a:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/amap/api/col/3sl/oc;->b:I

    .line 182
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v2

    sub-int/2addr v2, v1

    add-int/2addr v3, v2

    iput v3, p0, Lcom/amap/api/col/3sl/oc;->b:I

    goto :goto_0

    .line 184
    :cond_1
    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/oc;->e(I)V

    return-void
.end method

.method private c(Z)V
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 249
    invoke-direct {p0, v0, v1}, Lcom/amap/api/col/3sl/oc;->c(II)V

    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/oc;->b(Z)V

    return-void
.end method

.method private d()I
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/oc;->a:Ljava/nio/ByteBuffer;

    .line 150
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    iget v1, p0, Lcom/amap/api/col/3sl/oc;->b:I

    sub-int/2addr v0, v1

    return v0
.end method

.method private static d(I)Ljava/nio/ByteBuffer;
    .locals 1

    .line 119
    invoke-static {p0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 120
    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    return-object p0
.end method

.method private d(II)[B
    .locals 1

    .line 827
    invoke-direct {p0}, Lcom/amap/api/col/3sl/oc;->e()V

    .line 828
    new-array p2, p2, [B

    iget-object v0, p0, Lcom/amap/api/col/3sl/oc;->a:Ljava/nio/ByteBuffer;

    .line 829
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object p1, p0, Lcom/amap/api/col/3sl/oc;->a:Ljava/nio/ByteBuffer;

    .line 830
    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    return-object p2
.end method

.method private e()V
    .locals 2

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/oc;->h:Z

    if-eqz v0, :cond_0

    return-void

    .line 485
    :cond_0
    new-instance v0, Ljava/lang/AssertionError;

    const-string v1, "FlatBuffers: you can only access the serialized buffer after it has been finished by FlatBufferBuilder.finish()."

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0
.end method

.method private e(I)V
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_0

    iget-object v2, p0, Lcom/amap/api/col/3sl/oc;->a:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/amap/api/col/3sl/oc;->b:I

    add-int/lit8 v3, v3, -0x1

    iput v3, p0, Lcom/amap/api/col/3sl/oc;->b:I

    .line 159
    invoke-virtual {v2, v3, v0}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private f()V
    .locals 2

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/oc;->g:Z

    if-nez v0, :cond_0

    return-void

    .line 496
    :cond_0
    new-instance v0, Ljava/lang/AssertionError;

    const-string v1, "FlatBuffers: object serialization must not be nested."

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0
.end method

.method private f(I)V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/oc;->a:Ljava/nio/ByteBuffer;

    iget v1, p0, Lcom/amap/api/col/3sl/oc;->b:I

    add-int/lit8 v1, v1, -0x4

    iput v1, p0, Lcom/amap/api/col/3sl/oc;->b:I

    .line 217
    invoke-virtual {v0, v1, p1}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    return-void
.end method

.method private g(I)V
    .locals 2

    const/4 v0, 0x4

    const/4 v1, 0x0

    .line 270
    invoke-direct {p0, v0, v1}, Lcom/amap/api/col/3sl/oc;->c(II)V

    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/oc;->f(I)V

    return-void
.end method

.method private h(I)V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/oc;->e:[I

    .line 669
    invoke-direct {p0}, Lcom/amap/api/col/3sl/oc;->d()I

    move-result v1

    aput v1, v0, p1

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 2

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/oc;->g:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/oc;->g:Z

    iget v0, p0, Lcom/amap/api/col/3sl/oc;->l:I

    .line 367
    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/oc;->f(I)V

    .line 368
    invoke-direct {p0}, Lcom/amap/api/col/3sl/oc;->d()I

    move-result v0

    return v0

    .line 365
    :cond_0
    new-instance v0, Ljava/lang/AssertionError;

    const-string v1, "FlatBuffers: endVector called without startVector"

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0
.end method

.method public a(Ljava/lang/CharSequence;)I
    .locals 3

    .line 427
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/amap/api/col/3sl/oc;->n:Ljava/nio/charset/CharsetEncoder;

    .line 428
    invoke-virtual {v1}, Ljava/nio/charset/CharsetEncoder;->maxBytesPerChar()F

    move-result v1

    mul-float v0, v0, v1

    float-to-int v0, v0

    iget-object v1, p0, Lcom/amap/api/col/3sl/oc;->o:Ljava/nio/ByteBuffer;

    if-eqz v1, :cond_0

    .line 429
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v1

    if-ge v1, v0, :cond_1

    :cond_0
    const/16 v1, 0x80

    .line 430
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/oc;->o:Ljava/nio/ByteBuffer;

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/oc;->o:Ljava/nio/ByteBuffer;

    .line 433
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 435
    instance-of v0, p1, Ljava/nio/CharBuffer;

    if-eqz v0, :cond_2

    check-cast p1, Ljava/nio/CharBuffer;

    goto :goto_0

    .line 436
    :cond_2
    invoke-static {p1}, Ljava/nio/CharBuffer;->wrap(Ljava/lang/CharSequence;)Ljava/nio/CharBuffer;

    move-result-object p1

    :goto_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/oc;->n:Ljava/nio/charset/CharsetEncoder;

    iget-object v1, p0, Lcom/amap/api/col/3sl/oc;->o:Ljava/nio/ByteBuffer;

    const/4 v2, 0x1

    .line 437
    invoke-virtual {v0, p1, v1, v2}, Ljava/nio/charset/CharsetEncoder;->encode(Ljava/nio/CharBuffer;Ljava/nio/ByteBuffer;Z)Ljava/nio/charset/CoderResult;

    move-result-object p1

    .line 438
    invoke-virtual {p1}, Ljava/nio/charset/CoderResult;->isError()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 440
    :try_start_0
    invoke-virtual {p1}, Ljava/nio/charset/CoderResult;->throwException()V
    :try_end_0
    .catch Ljava/nio/charset/CharacterCodingException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 442
    new-instance v0, Ljava/lang/Error;

    invoke-direct {v0, p1}, Ljava/lang/Error;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :cond_3
    :goto_1
    iget-object p1, p0, Lcom/amap/api/col/3sl/oc;->o:Ljava/nio/ByteBuffer;

    .line 446
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    iget-object p1, p0, Lcom/amap/api/col/3sl/oc;->o:Ljava/nio/ByteBuffer;

    .line 447
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/oc;->c(Ljava/nio/ByteBuffer;)I

    move-result p1

    return p1
.end method

.method public final a(Ljava/nio/ByteBuffer;)Lcom/amap/api/col/3sl/oc;
    .locals 1

    iput-object p1, p0, Lcom/amap/api/col/3sl/oc;->a:Ljava/nio/ByteBuffer;

    .line 98
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    iget-object p1, p0, Lcom/amap/api/col/3sl/oc;->a:Ljava/nio/ByteBuffer;

    .line 99
    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    const/4 p1, 0x1

    iput p1, p0, Lcom/amap/api/col/3sl/oc;->d:I

    iget-object p1, p0, Lcom/amap/api/col/3sl/oc;->a:Ljava/nio/ByteBuffer;

    .line 101
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3sl/oc;->b:I

    const/4 p1, 0x0

    iput p1, p0, Lcom/amap/api/col/3sl/oc;->f:I

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/oc;->g:Z

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/oc;->h:Z

    iput p1, p0, Lcom/amap/api/col/3sl/oc;->i:I

    iput p1, p0, Lcom/amap/api/col/3sl/oc;->k:I

    iput p1, p0, Lcom/amap/api/col/3sl/oc;->l:I

    return-object p0
.end method

.method public final a(B)V
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 256
    invoke-direct {p0, v0, v1}, Lcom/amap/api/col/3sl/oc;->c(II)V

    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/oc;->b(B)V

    return-void
.end method

.method public final a(I)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x4

    .line 299
    invoke-direct {p0, v1, v0}, Lcom/amap/api/col/3sl/oc;->c(II)V

    sget-boolean v0, Lcom/amap/api/col/3sl/oc;->p:Z

    if-nez v0, :cond_1

    .line 300
    invoke-direct {p0}, Lcom/amap/api/col/3sl/oc;->d()I

    move-result v0

    if-gt p1, v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/AssertionError;

    invoke-direct {p1}, Ljava/lang/AssertionError;-><init>()V

    throw p1

    .line 301
    :cond_1
    :goto_0
    invoke-direct {p0}, Lcom/amap/api/col/3sl/oc;->d()I

    move-result v0

    sub-int/2addr v0, p1

    add-int/2addr v0, v1

    .line 302
    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/oc;->f(I)V

    return-void
.end method

.method public final a(IB)V
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/oc;->m:Z

    if-nez v0, :cond_0

    if-eqz p2, :cond_1

    .line 580
    :cond_0
    invoke-virtual {p0, p2}, Lcom/amap/api/col/3sl/oc;->a(B)V

    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/oc;->h(I)V

    :cond_1
    return-void
.end method

.method public final a(II)V
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/oc;->m:Z

    if-nez v0, :cond_0

    if-eqz p2, :cond_1

    .line 602
    :cond_0
    invoke-direct {p0, p2}, Lcom/amap/api/col/3sl/oc;->g(I)V

    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/oc;->h(I)V

    :cond_1
    return-void
.end method

.method public final a(III)V
    .locals 0

    .line 349
    invoke-direct {p0}, Lcom/amap/api/col/3sl/oc;->f()V

    iput p2, p0, Lcom/amap/api/col/3sl/oc;->l:I

    mul-int p1, p1, p2

    const/4 p2, 0x4

    .line 351
    invoke-direct {p0, p2, p1}, Lcom/amap/api/col/3sl/oc;->c(II)V

    .line 352
    invoke-direct {p0, p3, p1}, Lcom/amap/api/col/3sl/oc;->c(II)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/oc;->g:Z

    return-void
.end method

.method public final a(IJ)V
    .locals 3

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/oc;->m:Z

    if-nez v0, :cond_0

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-eqz v2, :cond_1

    .line 613
    :cond_0
    invoke-direct {p0, p2, p3}, Lcom/amap/api/col/3sl/oc;->b(J)V

    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/oc;->h(I)V

    :cond_1
    return-void
.end method

.method public final a(IS)V
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/oc;->m:Z

    if-nez v0, :cond_0

    if-eqz p2, :cond_1

    .line 591
    :cond_0
    invoke-direct {p0, p2}, Lcom/amap/api/col/3sl/oc;->b(S)V

    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/oc;->h(I)V

    :cond_1
    return-void
.end method

.method public final a(Z)V
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/oc;->m:Z

    if-nez v0, :cond_0

    if-eqz p1, :cond_1

    .line 569
    :cond_0
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/oc;->c(Z)V

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/oc;->h(I)V

    :cond_1
    return-void
.end method

.method public final b()I
    .locals 11

    iget-object v0, p0, Lcom/amap/api/col/3sl/oc;->e:[I

    if-eqz v0, :cond_7

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/oc;->g:Z

    if-eqz v0, :cond_7

    const/4 v0, 0x0

    .line 681
    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/oc;->g(I)V

    .line 682
    invoke-direct {p0}, Lcom/amap/api/col/3sl/oc;->d()I

    move-result v1

    iget v2, p0, Lcom/amap/api/col/3sl/oc;->f:I

    add-int/lit8 v2, v2, -0x1

    :goto_0
    if-ltz v2, :cond_1

    iget-object v3, p0, Lcom/amap/api/col/3sl/oc;->e:[I

    .line 686
    aget v3, v3, v2

    if-eqz v3, :cond_0

    sub-int v3, v1, v3

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    :goto_1
    int-to-short v3, v3

    .line 687
    invoke-direct {p0, v3}, Lcom/amap/api/col/3sl/oc;->b(S)V

    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    :cond_1
    iget v2, p0, Lcom/amap/api/col/3sl/oc;->i:I

    sub-int v2, v1, v2

    int-to-short v2, v2

    .line 691
    invoke-direct {p0, v2}, Lcom/amap/api/col/3sl/oc;->b(S)V

    iget v2, p0, Lcom/amap/api/col/3sl/oc;->f:I

    const/4 v3, 0x2

    add-int/2addr v2, v3

    mul-int/lit8 v2, v2, 0x2

    int-to-short v2, v2

    .line 692
    invoke-direct {p0, v2}, Lcom/amap/api/col/3sl/oc;->b(S)V

    const/4 v2, 0x0

    :goto_2
    iget v4, p0, Lcom/amap/api/col/3sl/oc;->k:I

    if-ge v2, v4, :cond_4

    iget-object v4, p0, Lcom/amap/api/col/3sl/oc;->a:Ljava/nio/ByteBuffer;

    .line 698
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v4

    iget-object v5, p0, Lcom/amap/api/col/3sl/oc;->j:[I

    aget v5, v5, v2

    sub-int/2addr v4, v5

    iget v5, p0, Lcom/amap/api/col/3sl/oc;->b:I

    iget-object v6, p0, Lcom/amap/api/col/3sl/oc;->a:Ljava/nio/ByteBuffer;

    .line 700
    invoke-virtual {v6, v4}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v6

    iget-object v7, p0, Lcom/amap/api/col/3sl/oc;->a:Ljava/nio/ByteBuffer;

    .line 701
    invoke-virtual {v7, v5}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v7

    if-ne v6, v7, :cond_3

    const/4 v7, 0x2

    :goto_3
    if-ge v7, v6, :cond_2

    iget-object v8, p0, Lcom/amap/api/col/3sl/oc;->a:Ljava/nio/ByteBuffer;

    add-int v9, v4, v7

    .line 703
    invoke-virtual {v8, v9}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v8

    iget-object v9, p0, Lcom/amap/api/col/3sl/oc;->a:Ljava/nio/ByteBuffer;

    add-int v10, v5, v7

    invoke-virtual {v9, v10}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v9

    if-ne v8, v9, :cond_3

    add-int/lit8 v7, v7, 0x2

    goto :goto_3

    :cond_2
    iget-object v4, p0, Lcom/amap/api/col/3sl/oc;->j:[I

    .line 707
    aget v2, v4, v2

    goto :goto_4

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_4
    const/4 v2, 0x0

    :goto_4
    if-eqz v2, :cond_5

    iget-object v3, p0, Lcom/amap/api/col/3sl/oc;->a:Ljava/nio/ByteBuffer;

    .line 715
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v3

    sub-int/2addr v3, v1

    iput v3, p0, Lcom/amap/api/col/3sl/oc;->b:I

    iget-object v4, p0, Lcom/amap/api/col/3sl/oc;->a:Ljava/nio/ByteBuffer;

    sub-int/2addr v2, v1

    .line 717
    invoke-virtual {v4, v3, v2}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    goto :goto_5

    :cond_5
    iget v2, p0, Lcom/amap/api/col/3sl/oc;->k:I

    iget-object v4, p0, Lcom/amap/api/col/3sl/oc;->j:[I

    .line 721
    array-length v5, v4

    if-ne v2, v5, :cond_6

    mul-int/lit8 v2, v2, 0x2

    invoke-static {v4, v2}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v2

    iput-object v2, p0, Lcom/amap/api/col/3sl/oc;->j:[I

    :cond_6
    iget-object v2, p0, Lcom/amap/api/col/3sl/oc;->j:[I

    iget v3, p0, Lcom/amap/api/col/3sl/oc;->k:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lcom/amap/api/col/3sl/oc;->k:I

    .line 722
    invoke-direct {p0}, Lcom/amap/api/col/3sl/oc;->d()I

    move-result v4

    aput v4, v2, v3

    iget-object v2, p0, Lcom/amap/api/col/3sl/oc;->a:Ljava/nio/ByteBuffer;

    .line 724
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v3

    sub-int/2addr v3, v1

    invoke-direct {p0}, Lcom/amap/api/col/3sl/oc;->d()I

    move-result v4

    sub-int/2addr v4, v1

    invoke-virtual {v2, v3, v4}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    :goto_5
    iput-boolean v0, p0, Lcom/amap/api/col/3sl/oc;->g:Z

    return v1

    .line 680
    :cond_7
    new-instance v0, Ljava/lang/AssertionError;

    const-string v1, "FlatBuffers: endObject called without startObject"

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    goto :goto_7

    :goto_6
    throw v0

    :goto_7
    goto :goto_6
.end method

.method public final b(I)V
    .locals 2

    .line 552
    invoke-direct {p0}, Lcom/amap/api/col/3sl/oc;->f()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/oc;->e:[I

    if-eqz v0, :cond_0

    .line 553
    array-length v0, v0

    if-ge v0, p1, :cond_1

    :cond_0
    new-array v0, p1, [I

    iput-object v0, p0, Lcom/amap/api/col/3sl/oc;->e:[I

    :cond_1
    iput p1, p0, Lcom/amap/api/col/3sl/oc;->f:I

    iget-object v0, p0, Lcom/amap/api/col/3sl/oc;->e:[I

    const/4 v1, 0x0

    .line 555
    invoke-static {v0, v1, p1, v1}, Ljava/util/Arrays;->fill([IIII)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/oc;->g:Z

    .line 557
    invoke-direct {p0}, Lcom/amap/api/col/3sl/oc;->d()I

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3sl/oc;->i:I

    return-void
.end method

.method public final b(II)V
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/oc;->m:Z

    if-nez v0, :cond_0

    if-eqz p2, :cond_1

    .line 646
    :cond_0
    invoke-virtual {p0, p2}, Lcom/amap/api/col/3sl/oc;->a(I)V

    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/oc;->h(I)V

    :cond_1
    return-void
.end method

.method public final c(I)V
    .locals 2

    iget v0, p0, Lcom/amap/api/col/3sl/oc;->d:I

    const/4 v1, 0x4

    .line 754
    invoke-direct {p0, v0, v1}, Lcom/amap/api/col/3sl/oc;->c(II)V

    .line 755
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/oc;->a(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/oc;->a:Ljava/nio/ByteBuffer;

    iget v0, p0, Lcom/amap/api/col/3sl/oc;->b:I

    .line 756
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/oc;->h:Z

    return-void
.end method

.method public final c()[B
    .locals 3

    iget v0, p0, Lcom/amap/api/col/3sl/oc;->b:I

    iget-object v1, p0, Lcom/amap/api/col/3sl/oc;->a:Ljava/nio/ByteBuffer;

    .line 840
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v1

    iget v2, p0, Lcom/amap/api/col/3sl/oc;->b:I

    sub-int/2addr v1, v2

    invoke-direct {p0, v0, v1}, Lcom/amap/api/col/3sl/oc;->d(II)[B

    move-result-object v0

    return-object v0
.end method

.class public Lcom/amap/api/col/3l/lc;
.super Ljava/lang/Object;
.source "FlatBufferBuilder.java"


# static fields
.field static final c:Ljava/nio/charset/Charset;

.field static final synthetic p:Z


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

    .line 40
    const-class v0, Lcom/amap/api/col/3l/lc;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    sput-boolean v0, Lcom/amap/api/col/3l/lc;->p:Z

    const-string v0, "UTF-8"

    .line 44
    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Lcom/amap/api/col/3l/lc;->c:Ljava/nio/charset/Charset;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 45
    iput v0, p0, Lcom/amap/api/col/3l/lc;->d:I

    const/4 v0, 0x0

    .line 46
    iput-object v0, p0, Lcom/amap/api/col/3l/lc;->e:[I

    const/4 v0, 0x0

    .line 47
    iput v0, p0, Lcom/amap/api/col/3l/lc;->f:I

    .line 48
    iput-boolean v0, p0, Lcom/amap/api/col/3l/lc;->g:Z

    .line 49
    iput-boolean v0, p0, Lcom/amap/api/col/3l/lc;->h:Z

    const/16 v1, 0x10

    new-array v1, v1, [I

    .line 51
    iput-object v1, p0, Lcom/amap/api/col/3l/lc;->j:[I

    .line 52
    iput v0, p0, Lcom/amap/api/col/3l/lc;->k:I

    .line 53
    iput v0, p0, Lcom/amap/api/col/3l/lc;->l:I

    .line 54
    iput-boolean v0, p0, Lcom/amap/api/col/3l/lc;->m:Z

    .line 55
    sget-object v0, Lcom/amap/api/col/3l/lc;->c:Ljava/nio/charset/Charset;

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->newEncoder()Ljava/nio/charset/CharsetEncoder;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3l/lc;->n:Ljava/nio/charset/CharsetEncoder;

    const/16 v0, 0x400

    .line 66
    iput v0, p0, Lcom/amap/api/col/3l/lc;->b:I

    .line 67
    invoke-static {v0}, Lcom/amap/api/col/3l/lc;->d(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3l/lc;->a:Ljava/nio/ByteBuffer;

    return-void
.end method

.method public constructor <init>(Ljava/nio/ByteBuffer;)V
    .locals 2

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 45
    iput v0, p0, Lcom/amap/api/col/3l/lc;->d:I

    const/4 v0, 0x0

    .line 46
    iput-object v0, p0, Lcom/amap/api/col/3l/lc;->e:[I

    const/4 v0, 0x0

    .line 47
    iput v0, p0, Lcom/amap/api/col/3l/lc;->f:I

    .line 48
    iput-boolean v0, p0, Lcom/amap/api/col/3l/lc;->g:Z

    .line 49
    iput-boolean v0, p0, Lcom/amap/api/col/3l/lc;->h:Z

    const/16 v1, 0x10

    new-array v1, v1, [I

    .line 51
    iput-object v1, p0, Lcom/amap/api/col/3l/lc;->j:[I

    .line 52
    iput v0, p0, Lcom/amap/api/col/3l/lc;->k:I

    .line 53
    iput v0, p0, Lcom/amap/api/col/3l/lc;->l:I

    .line 54
    iput-boolean v0, p0, Lcom/amap/api/col/3l/lc;->m:Z

    .line 55
    sget-object v0, Lcom/amap/api/col/3l/lc;->c:Ljava/nio/charset/Charset;

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->newEncoder()Ljava/nio/charset/CharsetEncoder;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3l/lc;->n:Ljava/nio/charset/CharsetEncoder;

    .line 85
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3l/lc;->a(Ljava/nio/ByteBuffer;)Lcom/amap/api/col/3l/lc;

    return-void
.end method

.method private a(J)V
    .locals 2

    .line 225
    iget-object v0, p0, Lcom/amap/api/col/3l/lc;->a:Ljava/nio/ByteBuffer;

    iget v1, p0, Lcom/amap/api/col/3l/lc;->b:I

    add-int/lit8 v1, v1, -0x8

    iput v1, p0, Lcom/amap/api/col/3l/lc;->b:I

    invoke-virtual {v0, v1, p1, p2}, Ljava/nio/ByteBuffer;->putLong(IJ)Ljava/nio/ByteBuffer;

    return-void
.end method

.method private a(S)V
    .locals 2

    .line 209
    iget-object v0, p0, Lcom/amap/api/col/3l/lc;->a:Ljava/nio/ByteBuffer;

    iget v1, p0, Lcom/amap/api/col/3l/lc;->b:I

    add-int/lit8 v1, v1, -0x2

    iput v1, p0, Lcom/amap/api/col/3l/lc;->b:I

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
    invoke-static {v1}, Lcom/amap/api/col/3l/lc;->d(I)Ljava/nio/ByteBuffer;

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

    .line 201
    iget-object v0, p0, Lcom/amap/api/col/3l/lc;->a:Ljava/nio/ByteBuffer;

    iget v1, p0, Lcom/amap/api/col/3l/lc;->b:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/amap/api/col/3l/lc;->b:I

    invoke-virtual {v0, v1, p1}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    return-void
.end method

.method private b(J)V
    .locals 2

    const/16 v0, 0x8

    const/4 v1, 0x0

    .line 277
    invoke-direct {p0, v0, v1}, Lcom/amap/api/col/3l/lc;->c(II)V

    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3l/lc;->a(J)V

    return-void
.end method

.method private b(S)V
    .locals 2

    const/4 v0, 0x2

    const/4 v1, 0x0

    .line 263
    invoke-direct {p0, v0, v1}, Lcom/amap/api/col/3l/lc;->c(II)V

    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/lc;->a(S)V

    return-void
.end method

.method private b(Z)V
    .locals 2

    .line 193
    iget-object v0, p0, Lcom/amap/api/col/3l/lc;->a:Ljava/nio/ByteBuffer;

    iget v1, p0, Lcom/amap/api/col/3l/lc;->b:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/amap/api/col/3l/lc;->b:I

    int-to-byte p1, p1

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
    invoke-virtual {p0, v1}, Lcom/amap/api/col/3l/lc;->a(B)V

    const/4 v1, 0x1

    .line 459
    invoke-virtual {p0, v1, v0, v1}, Lcom/amap/api/col/3l/lc;->a(III)V

    .line 460
    iget-object v1, p0, Lcom/amap/api/col/3l/lc;->a:Ljava/nio/ByteBuffer;

    iget v2, p0, Lcom/amap/api/col/3l/lc;->b:I

    sub-int/2addr v2, v0

    iput v2, p0, Lcom/amap/api/col/3l/lc;->b:I

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 461
    iget-object v0, p0, Lcom/amap/api/col/3l/lc;->a:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->put(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    .line 462
    invoke-virtual {p0}, Lcom/amap/api/col/3l/lc;->a()I

    move-result p1

    return p1
.end method

.method private c(II)V
    .locals 4

    .line 174
    iget v0, p0, Lcom/amap/api/col/3l/lc;->d:I

    if-le p1, v0, :cond_0

    iput p1, p0, Lcom/amap/api/col/3l/lc;->d:I

    .line 177
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/lc;->a:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    iget v1, p0, Lcom/amap/api/col/3l/lc;->b:I

    sub-int/2addr v0, v1

    add-int/2addr v0, p2

    not-int v0, v0

    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v1, p1, -0x1

    and-int/2addr v0, v1

    .line 179
    :goto_0
    iget v1, p0, Lcom/amap/api/col/3l/lc;->b:I

    add-int v2, v0, p1

    add-int/2addr v2, p2

    if-ge v1, v2, :cond_1

    .line 180
    iget-object v1, p0, Lcom/amap/api/col/3l/lc;->a:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v1

    .line 181
    iget-object v2, p0, Lcom/amap/api/col/3l/lc;->a:Ljava/nio/ByteBuffer;

    invoke-static {v2}, Lcom/amap/api/col/3l/lc;->b(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v2

    iput-object v2, p0, Lcom/amap/api/col/3l/lc;->a:Ljava/nio/ByteBuffer;

    .line 182
    iget v3, p0, Lcom/amap/api/col/3l/lc;->b:I

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v2

    sub-int/2addr v2, v1

    add-int/2addr v3, v2

    iput v3, p0, Lcom/amap/api/col/3l/lc;->b:I

    goto :goto_0

    .line 184
    :cond_1
    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/lc;->e(I)V

    return-void
.end method

.method private c(Z)V
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 249
    invoke-direct {p0, v0, v1}, Lcom/amap/api/col/3l/lc;->c(II)V

    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/lc;->b(Z)V

    return-void
.end method

.method private d()I
    .locals 2

    .line 150
    iget-object v0, p0, Lcom/amap/api/col/3l/lc;->a:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    iget v1, p0, Lcom/amap/api/col/3l/lc;->b:I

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
    invoke-direct {p0}, Lcom/amap/api/col/3l/lc;->e()V

    .line 828
    new-array p2, p2, [B

    .line 829
    iget-object v0, p0, Lcom/amap/api/col/3l/lc;->a:Ljava/nio/ByteBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 830
    iget-object p1, p0, Lcom/amap/api/col/3l/lc;->a:Ljava/nio/ByteBuffer;

    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    return-object p2
.end method

.method private e()V
    .locals 2

    .line 484
    iget-boolean v0, p0, Lcom/amap/api/col/3l/lc;->h:Z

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

    .line 159
    iget-object v2, p0, Lcom/amap/api/col/3l/lc;->a:Ljava/nio/ByteBuffer;

    iget v3, p0, Lcom/amap/api/col/3l/lc;->b:I

    add-int/lit8 v3, v3, -0x1

    iput v3, p0, Lcom/amap/api/col/3l/lc;->b:I

    invoke-virtual {v2, v3, v0}, Ljava/nio/ByteBuffer;->put(IB)Ljava/nio/ByteBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private f()V
    .locals 2

    .line 495
    iget-boolean v0, p0, Lcom/amap/api/col/3l/lc;->g:Z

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

    .line 217
    iget-object v0, p0, Lcom/amap/api/col/3l/lc;->a:Ljava/nio/ByteBuffer;

    iget v1, p0, Lcom/amap/api/col/3l/lc;->b:I

    add-int/lit8 v1, v1, -0x4

    iput v1, p0, Lcom/amap/api/col/3l/lc;->b:I

    invoke-virtual {v0, v1, p1}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    return-void
.end method

.method private g(I)V
    .locals 2

    const/4 v0, 0x4

    const/4 v1, 0x0

    .line 270
    invoke-direct {p0, v0, v1}, Lcom/amap/api/col/3l/lc;->c(II)V

    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/lc;->f(I)V

    return-void
.end method

.method private h(I)V
    .locals 2

    .line 669
    iget-object v0, p0, Lcom/amap/api/col/3l/lc;->e:[I

    invoke-direct {p0}, Lcom/amap/api/col/3l/lc;->d()I

    move-result v1

    aput v1, v0, p1

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 2

    .line 364
    iget-boolean v0, p0, Lcom/amap/api/col/3l/lc;->g:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 366
    iput-boolean v0, p0, Lcom/amap/api/col/3l/lc;->g:Z

    .line 367
    iget v0, p0, Lcom/amap/api/col/3l/lc;->l:I

    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/lc;->f(I)V

    .line 368
    invoke-direct {p0}, Lcom/amap/api/col/3l/lc;->d()I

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

    .line 428
    iget-object v1, p0, Lcom/amap/api/col/3l/lc;->n:Ljava/nio/charset/CharsetEncoder;

    invoke-virtual {v1}, Ljava/nio/charset/CharsetEncoder;->maxBytesPerChar()F

    move-result v1

    mul-float v0, v0, v1

    float-to-int v0, v0

    .line 429
    iget-object v1, p0, Lcom/amap/api/col/3l/lc;->o:Ljava/nio/ByteBuffer;

    if-eqz v1, :cond_0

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

    iput-object v0, p0, Lcom/amap/api/col/3l/lc;->o:Ljava/nio/ByteBuffer;

    .line 433
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3l/lc;->o:Ljava/nio/ByteBuffer;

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

    .line 437
    :goto_0
    iget-object v0, p0, Lcom/amap/api/col/3l/lc;->n:Ljava/nio/charset/CharsetEncoder;

    iget-object v1, p0, Lcom/amap/api/col/3l/lc;->o:Ljava/nio/ByteBuffer;

    const/4 v2, 0x1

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

    .line 446
    :cond_3
    :goto_1
    iget-object p1, p0, Lcom/amap/api/col/3l/lc;->o:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 447
    iget-object p1, p0, Lcom/amap/api/col/3l/lc;->o:Ljava/nio/ByteBuffer;

    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/lc;->c(Ljava/nio/ByteBuffer;)I

    move-result p1

    return p1
.end method

.method public final a(Ljava/nio/ByteBuffer;)Lcom/amap/api/col/3l/lc;
    .locals 1

    .line 97
    iput-object p1, p0, Lcom/amap/api/col/3l/lc;->a:Ljava/nio/ByteBuffer;

    .line 98
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 99
    iget-object p1, p0, Lcom/amap/api/col/3l/lc;->a:Ljava/nio/ByteBuffer;

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    const/4 p1, 0x1

    .line 100
    iput p1, p0, Lcom/amap/api/col/3l/lc;->d:I

    .line 101
    iget-object p1, p0, Lcom/amap/api/col/3l/lc;->a:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3l/lc;->b:I

    const/4 p1, 0x0

    .line 102
    iput p1, p0, Lcom/amap/api/col/3l/lc;->f:I

    .line 103
    iput-boolean p1, p0, Lcom/amap/api/col/3l/lc;->g:Z

    .line 104
    iput-boolean p1, p0, Lcom/amap/api/col/3l/lc;->h:Z

    .line 105
    iput p1, p0, Lcom/amap/api/col/3l/lc;->i:I

    .line 106
    iput p1, p0, Lcom/amap/api/col/3l/lc;->k:I

    .line 107
    iput p1, p0, Lcom/amap/api/col/3l/lc;->l:I

    return-object p0
.end method

.method public final a(B)V
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 256
    invoke-direct {p0, v0, v1}, Lcom/amap/api/col/3l/lc;->c(II)V

    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/lc;->b(B)V

    return-void
.end method

.method public final a(I)V
    .locals 2

    const/4 v0, 0x4

    const/4 v1, 0x0

    .line 299
    invoke-direct {p0, v0, v1}, Lcom/amap/api/col/3l/lc;->c(II)V

    .line 300
    sget-boolean v1, Lcom/amap/api/col/3l/lc;->p:Z

    if-nez v1, :cond_1

    invoke-direct {p0}, Lcom/amap/api/col/3l/lc;->d()I

    move-result v1

    if-gt p1, v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/AssertionError;

    invoke-direct {p1}, Ljava/lang/AssertionError;-><init>()V

    throw p1

    .line 301
    :cond_1
    :goto_0
    invoke-direct {p0}, Lcom/amap/api/col/3l/lc;->d()I

    move-result v1

    sub-int/2addr v1, p1

    add-int/2addr v1, v0

    .line 302
    invoke-direct {p0, v1}, Lcom/amap/api/col/3l/lc;->f(I)V

    return-void
.end method

.method public final a(IB)V
    .locals 1

    .line 580
    iget-boolean v0, p0, Lcom/amap/api/col/3l/lc;->m:Z

    if-nez v0, :cond_0

    if-eqz p2, :cond_1

    :cond_0
    invoke-virtual {p0, p2}, Lcom/amap/api/col/3l/lc;->a(B)V

    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/lc;->h(I)V

    :cond_1
    return-void
.end method

.method public final a(II)V
    .locals 1

    .line 602
    iget-boolean v0, p0, Lcom/amap/api/col/3l/lc;->m:Z

    if-nez v0, :cond_0

    if-eqz p2, :cond_1

    :cond_0
    invoke-direct {p0, p2}, Lcom/amap/api/col/3l/lc;->g(I)V

    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/lc;->h(I)V

    :cond_1
    return-void
.end method

.method public final a(III)V
    .locals 0

    .line 349
    invoke-direct {p0}, Lcom/amap/api/col/3l/lc;->f()V

    .line 350
    iput p2, p0, Lcom/amap/api/col/3l/lc;->l:I

    mul-int p1, p1, p2

    const/4 p2, 0x4

    .line 351
    invoke-direct {p0, p2, p1}, Lcom/amap/api/col/3l/lc;->c(II)V

    .line 352
    invoke-direct {p0, p3, p1}, Lcom/amap/api/col/3l/lc;->c(II)V

    const/4 p1, 0x1

    .line 353
    iput-boolean p1, p0, Lcom/amap/api/col/3l/lc;->g:Z

    return-void
.end method

.method public final a(IJ)V
    .locals 3

    .line 613
    iget-boolean v0, p0, Lcom/amap/api/col/3l/lc;->m:Z

    if-nez v0, :cond_0

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-eqz v2, :cond_1

    :cond_0
    invoke-direct {p0, p2, p3}, Lcom/amap/api/col/3l/lc;->b(J)V

    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/lc;->h(I)V

    :cond_1
    return-void
.end method

.method public final a(IS)V
    .locals 1

    .line 591
    iget-boolean v0, p0, Lcom/amap/api/col/3l/lc;->m:Z

    if-nez v0, :cond_0

    if-eqz p2, :cond_1

    :cond_0
    invoke-direct {p0, p2}, Lcom/amap/api/col/3l/lc;->b(S)V

    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/lc;->h(I)V

    :cond_1
    return-void
.end method

.method public final a(Z)V
    .locals 1

    .line 569
    iget-boolean v0, p0, Lcom/amap/api/col/3l/lc;->m:Z

    if-nez v0, :cond_0

    if-eqz p1, :cond_1

    :cond_0
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/lc;->c(Z)V

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/lc;->h(I)V

    :cond_1
    return-void
.end method

.method public final b()I
    .locals 11

    .line 679
    iget-object v0, p0, Lcom/amap/api/col/3l/lc;->e:[I

    if-eqz v0, :cond_7

    iget-boolean v0, p0, Lcom/amap/api/col/3l/lc;->g:Z

    if-eqz v0, :cond_7

    const/4 v0, 0x0

    .line 681
    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/lc;->g(I)V

    .line 682
    invoke-direct {p0}, Lcom/amap/api/col/3l/lc;->d()I

    move-result v1

    .line 684
    iget v2, p0, Lcom/amap/api/col/3l/lc;->f:I

    add-int/lit8 v2, v2, -0x1

    :goto_0
    if-ltz v2, :cond_1

    .line 686
    iget-object v3, p0, Lcom/amap/api/col/3l/lc;->e:[I

    aget v4, v3, v2

    if-eqz v4, :cond_0

    aget v3, v3, v2

    sub-int v3, v1, v3

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    :goto_1
    int-to-short v3, v3

    .line 687
    invoke-direct {p0, v3}, Lcom/amap/api/col/3l/lc;->b(S)V

    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    .line 691
    :cond_1
    iget v2, p0, Lcom/amap/api/col/3l/lc;->i:I

    sub-int v2, v1, v2

    int-to-short v2, v2

    invoke-direct {p0, v2}, Lcom/amap/api/col/3l/lc;->b(S)V

    .line 692
    iget v2, p0, Lcom/amap/api/col/3l/lc;->f:I

    const/4 v3, 0x2

    add-int/2addr v2, v3

    mul-int/lit8 v2, v2, 0x2

    int-to-short v2, v2

    invoke-direct {p0, v2}, Lcom/amap/api/col/3l/lc;->b(S)V

    const/4 v2, 0x0

    .line 697
    :goto_2
    iget v4, p0, Lcom/amap/api/col/3l/lc;->k:I

    if-ge v2, v4, :cond_4

    .line 698
    iget-object v4, p0, Lcom/amap/api/col/3l/lc;->a:Ljava/nio/ByteBuffer;

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v4

    iget-object v5, p0, Lcom/amap/api/col/3l/lc;->j:[I

    aget v5, v5, v2

    sub-int/2addr v4, v5

    .line 699
    iget v5, p0, Lcom/amap/api/col/3l/lc;->b:I

    .line 700
    iget-object v6, p0, Lcom/amap/api/col/3l/lc;->a:Ljava/nio/ByteBuffer;

    invoke-virtual {v6, v4}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v6

    .line 701
    iget-object v7, p0, Lcom/amap/api/col/3l/lc;->a:Ljava/nio/ByteBuffer;

    invoke-virtual {v7, v5}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v7

    if-ne v6, v7, :cond_3

    const/4 v7, 0x2

    :goto_3
    if-ge v7, v6, :cond_2

    .line 703
    iget-object v8, p0, Lcom/amap/api/col/3l/lc;->a:Ljava/nio/ByteBuffer;

    add-int v9, v4, v7

    invoke-virtual {v8, v9}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v8

    iget-object v9, p0, Lcom/amap/api/col/3l/lc;->a:Ljava/nio/ByteBuffer;

    add-int v10, v5, v7

    invoke-virtual {v9, v10}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v9

    if-ne v8, v9, :cond_3

    add-int/lit8 v7, v7, 0x2

    goto :goto_3

    .line 707
    :cond_2
    iget-object v4, p0, Lcom/amap/api/col/3l/lc;->j:[I

    aget v2, v4, v2

    goto :goto_4

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_4
    const/4 v2, 0x0

    :goto_4
    if-eqz v2, :cond_5

    .line 715
    iget-object v3, p0, Lcom/amap/api/col/3l/lc;->a:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v3

    sub-int/2addr v3, v1

    iput v3, p0, Lcom/amap/api/col/3l/lc;->b:I

    .line 717
    iget-object v4, p0, Lcom/amap/api/col/3l/lc;->a:Ljava/nio/ByteBuffer;

    sub-int/2addr v2, v1

    invoke-virtual {v4, v3, v2}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    goto :goto_5

    .line 721
    :cond_5
    iget v2, p0, Lcom/amap/api/col/3l/lc;->k:I

    iget-object v4, p0, Lcom/amap/api/col/3l/lc;->j:[I

    array-length v5, v4

    if-ne v2, v5, :cond_6

    mul-int/lit8 v2, v2, 0x2

    invoke-static {v4, v2}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v2

    iput-object v2, p0, Lcom/amap/api/col/3l/lc;->j:[I

    .line 722
    :cond_6
    iget-object v2, p0, Lcom/amap/api/col/3l/lc;->j:[I

    iget v3, p0, Lcom/amap/api/col/3l/lc;->k:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lcom/amap/api/col/3l/lc;->k:I

    invoke-direct {p0}, Lcom/amap/api/col/3l/lc;->d()I

    move-result v4

    aput v4, v2, v3

    .line 724
    iget-object v2, p0, Lcom/amap/api/col/3l/lc;->a:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v3

    sub-int/2addr v3, v1

    invoke-direct {p0}, Lcom/amap/api/col/3l/lc;->d()I

    move-result v4

    sub-int/2addr v4, v1

    invoke-virtual {v2, v3, v4}, Ljava/nio/ByteBuffer;->putInt(II)Ljava/nio/ByteBuffer;

    .line 727
    :goto_5
    iput-boolean v0, p0, Lcom/amap/api/col/3l/lc;->g:Z

    return v1

    .line 680
    :cond_7
    new-instance v0, Ljava/lang/AssertionError;

    const-string v1, "FlatBuffers: endObject called without startObject"

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0
.end method

.method public final b(I)V
    .locals 2

    .line 552
    invoke-direct {p0}, Lcom/amap/api/col/3l/lc;->f()V

    .line 553
    iget-object v0, p0, Lcom/amap/api/col/3l/lc;->e:[I

    if-eqz v0, :cond_0

    array-length v0, v0

    if-ge v0, p1, :cond_1

    :cond_0
    new-array v0, p1, [I

    iput-object v0, p0, Lcom/amap/api/col/3l/lc;->e:[I

    .line 554
    :cond_1
    iput p1, p0, Lcom/amap/api/col/3l/lc;->f:I

    .line 555
    iget-object v0, p0, Lcom/amap/api/col/3l/lc;->e:[I

    const/4 v1, 0x0

    invoke-static {v0, v1, p1, v1}, Ljava/util/Arrays;->fill([IIII)V

    const/4 p1, 0x1

    .line 556
    iput-boolean p1, p0, Lcom/amap/api/col/3l/lc;->g:Z

    .line 557
    invoke-direct {p0}, Lcom/amap/api/col/3l/lc;->d()I

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3l/lc;->i:I

    return-void
.end method

.method public final b(II)V
    .locals 1

    .line 646
    iget-boolean v0, p0, Lcom/amap/api/col/3l/lc;->m:Z

    if-nez v0, :cond_0

    if-eqz p2, :cond_1

    :cond_0
    invoke-virtual {p0, p2}, Lcom/amap/api/col/3l/lc;->a(I)V

    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/lc;->h(I)V

    :cond_1
    return-void
.end method

.method public final c(I)V
    .locals 2

    .line 754
    iget v0, p0, Lcom/amap/api/col/3l/lc;->d:I

    const/4 v1, 0x4

    invoke-direct {p0, v0, v1}, Lcom/amap/api/col/3l/lc;->c(II)V

    .line 755
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3l/lc;->a(I)V

    .line 756
    iget-object p1, p0, Lcom/amap/api/col/3l/lc;->a:Ljava/nio/ByteBuffer;

    iget v0, p0, Lcom/amap/api/col/3l/lc;->b:I

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    const/4 p1, 0x1

    .line 757
    iput-boolean p1, p0, Lcom/amap/api/col/3l/lc;->h:Z

    return-void
.end method

.method public final c()[B
    .locals 3

    .line 840
    iget v0, p0, Lcom/amap/api/col/3l/lc;->b:I

    iget-object v1, p0, Lcom/amap/api/col/3l/lc;->a:Ljava/nio/ByteBuffer;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v1

    iget v2, p0, Lcom/amap/api/col/3l/lc;->b:I

    sub-int/2addr v1, v2

    invoke-direct {p0, v0, v1}, Lcom/amap/api/col/3l/lc;->d(II)[B

    move-result-object v0

    return-object v0
.end method

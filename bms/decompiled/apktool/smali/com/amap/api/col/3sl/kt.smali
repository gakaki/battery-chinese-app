.class public final Lcom/amap/api/col/3sl/kt;
.super Ljava/lang/Object;
.source "StrictLineReader.java"

# interfaces
.implements Ljava/io/Closeable;


# static fields
.field public static final a:Ljava/nio/charset/Charset;


# instance fields
.field private final b:Ljava/io/InputStream;

.field private final c:Ljava/nio/charset/Charset;

.field private d:[B

.field private e:I

.field private f:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "US-ASCII"

    .line 56
    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Lcom/amap/api/col/3sl/kt;->a:Ljava/nio/charset/Charset;

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V
    .locals 1

    const/4 v0, 0x0

    .line 87
    invoke-direct {p0, p1, p2, v0}, Lcom/amap/api/col/3sl/kt;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;B)V

    return-void
.end method

.method private constructor <init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;B)V
    .locals 0

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    sget-object p3, Lcom/amap/api/col/3sl/kt;->a:Ljava/nio/charset/Charset;

    .line 114
    invoke-virtual {p2, p3}, Ljava/nio/charset/Charset;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    iput-object p1, p0, Lcom/amap/api/col/3sl/kt;->b:Ljava/io/InputStream;

    iput-object p2, p0, Lcom/amap/api/col/3sl/kt;->c:Ljava/nio/charset/Charset;

    const/16 p1, 0x2000

    new-array p1, p1, [B

    iput-object p1, p0, Lcom/amap/api/col/3sl/kt;->d:[B

    return-void

    .line 115
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Unsupported encoding"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    const/4 p1, 0x0

    .line 109
    throw p1
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/kt;)Ljava/nio/charset/Charset;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/amap/api/col/3sl/kt;->c:Ljava/nio/charset/Charset;

    return-object p0
.end method

.method private b()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/kt;->b:Ljava/io/InputStream;

    iget-object v1, p0, Lcom/amap/api/col/3sl/kt;->d:[B

    .line 219
    array-length v2, v1

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    iput v3, p0, Lcom/amap/api/col/3sl/kt;->e:I

    iput v0, p0, Lcom/amap/api/col/3sl/kt;->f:I

    return-void

    .line 221
    :cond_0
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/kt;->b:Ljava/io/InputStream;

    .line 150
    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/kt;->d:[B

    if-eqz v1, :cond_7

    iget v1, p0, Lcom/amap/api/col/3sl/kt;->e:I

    iget v2, p0, Lcom/amap/api/col/3sl/kt;->f:I

    if-lt v1, v2, :cond_0

    .line 161
    invoke-direct {p0}, Lcom/amap/api/col/3sl/kt;->b()V

    :cond_0
    iget v1, p0, Lcom/amap/api/col/3sl/kt;->e:I

    :goto_0
    iget v2, p0, Lcom/amap/api/col/3sl/kt;->f:I

    const/16 v3, 0xa

    if-eq v1, v2, :cond_3

    iget-object v2, p0, Lcom/amap/api/col/3sl/kt;->d:[B

    .line 166
    aget-byte v4, v2, v1

    if-ne v4, v3, :cond_2

    iget v3, p0, Lcom/amap/api/col/3sl/kt;->e:I

    if-eq v1, v3, :cond_1

    add-int/lit8 v4, v1, -0x1

    .line 167
    aget-byte v5, v2, v4

    const/16 v6, 0xd

    if-ne v5, v6, :cond_1

    goto :goto_1

    :cond_1
    move v4, v1

    .line 168
    :goto_1
    new-instance v5, Ljava/lang/String;

    sub-int/2addr v4, v3

    iget-object v6, p0, Lcom/amap/api/col/3sl/kt;->c:Ljava/nio/charset/Charset;

    .line 169
    invoke-virtual {v6}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v2, v3, v4, v6}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/amap/api/col/3sl/kt;->e:I

    .line 171
    monitor-exit v0

    return-object v5

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 177
    :cond_3
    new-instance v1, Lcom/amap/api/col/3sl/kt$1;

    iget v2, p0, Lcom/amap/api/col/3sl/kt;->f:I

    iget v4, p0, Lcom/amap/api/col/3sl/kt;->e:I

    sub-int/2addr v2, v4

    add-int/lit8 v2, v2, 0x50

    invoke-direct {v1, p0, v2}, Lcom/amap/api/col/3sl/kt$1;-><init>(Lcom/amap/api/col/3sl/kt;I)V

    :cond_4
    iget-object v2, p0, Lcom/amap/api/col/3sl/kt;->d:[B

    iget v4, p0, Lcom/amap/api/col/3sl/kt;->e:I

    iget v5, p0, Lcom/amap/api/col/3sl/kt;->f:I

    sub-int/2addr v5, v4

    .line 194
    invoke-virtual {v1, v2, v4, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    const/4 v2, -0x1

    iput v2, p0, Lcom/amap/api/col/3sl/kt;->f:I

    .line 198
    invoke-direct {p0}, Lcom/amap/api/col/3sl/kt;->b()V

    iget v2, p0, Lcom/amap/api/col/3sl/kt;->e:I

    :goto_2
    iget v4, p0, Lcom/amap/api/col/3sl/kt;->f:I

    if-eq v2, v4, :cond_4

    iget-object v4, p0, Lcom/amap/api/col/3sl/kt;->d:[B

    .line 202
    aget-byte v5, v4, v2

    if-ne v5, v3, :cond_6

    iget v3, p0, Lcom/amap/api/col/3sl/kt;->e:I

    if-eq v2, v3, :cond_5

    sub-int v5, v2, v3

    .line 204
    invoke-virtual {v1, v4, v3, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    :cond_5
    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/amap/api/col/3sl/kt;->e:I

    .line 207
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toString()Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :cond_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 152
    :cond_7
    new-instance v1, Ljava/io/IOException;

    const-string v2, "LineReader is closed"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :catchall_0
    move-exception v1

    .line 211
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    :goto_3
    throw v1

    :goto_4
    goto :goto_3
.end method

.method public final close()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/kt;->b:Ljava/io/InputStream;

    .line 131
    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/kt;->d:[B

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/amap/api/col/3sl/kt;->d:[B

    iget-object v1, p0, Lcom/amap/api/col/3sl/kt;->b:Ljava/io/InputStream;

    .line 134
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 136
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

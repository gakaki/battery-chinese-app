.class public Lc/t/m/g/k0;
.super Ljava/lang/Object;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lc/t/m/g/k0$b;
    }
.end annotation


# static fields
.field public static f:Z = false

.field public static g:Lc/t/m/g/k0;


# instance fields
.field public a:Z

.field public final b:Ljava/io/File;

.field public c:Landroid/os/Handler;

.field public d:Landroid/os/HandlerThread;

.field public e:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/io/File;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 2
    iput-boolean p1, p0, Lc/t/m/g/k0;->e:Z

    .line 19
    iput-object p2, p0, Lc/t/m/g/k0;->b:Ljava/io/File;

    if-eqz p2, :cond_1

    .line 21
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 p1, 0x1

    :cond_1
    iput-boolean p1, p0, Lc/t/m/g/k0;->a:Z

    if-eqz p1, :cond_2

    .line 24
    new-instance p1, Landroid/os/HandlerThread;

    const-string v0, "log_worker"

    const/16 v1, 0xa

    invoke-direct {p1, v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    iput-object p1, p0, Lc/t/m/g/k0;->d:Landroid/os/HandlerThread;

    .line 25
    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 26
    new-instance p1, Lc/t/m/g/k0$b;

    iget-object v0, p0, Lc/t/m/g/k0;->d:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p1, p0, v0, v1}, Lc/t/m/g/k0$b;-><init>(Lc/t/m/g/k0;Landroid/os/Looper;Lc/t/m/g/k0$a;)V

    iput-object p1, p0, Lc/t/m/g/k0;->c:Landroid/os/Handler;

    .line 41
    :cond_2
    sget-boolean p1, Lc/t/m/g/k0;->f:Z

    if-eqz p1, :cond_3

    .line 42
    invoke-static {p2}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_3
    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/io/File;)Lc/t/m/g/k0;
    .locals 2

    .line 2
    sget-object v0, Lc/t/m/g/k0;->g:Lc/t/m/g/k0;

    if-nez v0, :cond_1

    .line 3
    const-class v0, Lc/t/m/g/k0;

    monitor-enter v0

    .line 4
    :try_start_0
    sget-object v1, Lc/t/m/g/k0;->g:Lc/t/m/g/k0;

    if-nez v1, :cond_0

    .line 5
    new-instance v1, Lc/t/m/g/k0;

    invoke-direct {v1, p0, p1}, Lc/t/m/g/k0;-><init>(Landroid/content/Context;Ljava/io/File;)V

    sput-object v1, Lc/t/m/g/k0;->g:Lc/t/m/g/k0;

    .line 7
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 9
    :cond_1
    :goto_0
    sget-object p0, Lc/t/m/g/k0;->g:Lc/t/m/g/k0;

    return-object p0
.end method

.method public static synthetic a(Lc/t/m/g/k0;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lc/t/m/g/k0;->e:Z

    return p0
.end method

.method public static a([B)[B
    .locals 5

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 18
    :cond_0
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 19
    new-instance v2, Ljava/util/zip/DeflaterOutputStream;

    invoke-direct {v2, v1}, Ljava/util/zip/DeflaterOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 21
    :try_start_0
    array-length v3, p0

    const/4 v4, 0x0

    invoke-virtual {v2, p0, v4, v3}, Ljava/util/zip/DeflaterOutputStream;->write([BII)V

    .line 22
    invoke-virtual {v2}, Ljava/util/zip/DeflaterOutputStream;->finish()V

    .line 23
    invoke-virtual {v2}, Ljava/util/zip/DeflaterOutputStream;->flush()V

    .line 24
    invoke-virtual {v2}, Ljava/util/zip/DeflaterOutputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 28
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0

    :catch_0
    return-object v0
.end method

.method public static b()Lc/t/m/g/k0;
    .locals 1

    .line 2
    sget-object v0, Lc/t/m/g/k0;->g:Lc/t/m/g/k0;

    return-object v0
.end method

.method public static synthetic b(Lc/t/m/g/k0;)Ljava/io/File;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/k0;->b:Ljava/io/File;

    return-object p0
.end method

.method public static b([B)[B
    .locals 6

    .line 3
    invoke-static {p0}, Lc/t/m/g/k0;->a([B)[B

    move-result-object p0

    .line 5
    invoke-static {p0}, Lc/t/m/g/k0;->c([B)[B

    move-result-object p0

    .line 6
    array-length v0, p0

    const/4 v1, 0x4

    add-int/2addr v0, v1

    new-array v0, v0, [B

    .line 7
    array-length v2, p0

    shr-int/lit8 v3, v2, 0x8

    .line 9
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->byteValue()B

    move-result v3

    const/4 v4, 0x0

    aput-byte v3, v0, v4

    shr-int/lit8 v3, v2, 0x18

    .line 10
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->byteValue()B

    move-result v3

    const/4 v5, 0x1

    aput-byte v3, v0, v5

    shr-int/lit8 v3, v2, 0x10

    .line 11
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->byteValue()B

    move-result v3

    const/4 v5, 0x2

    aput-byte v3, v0, v5

    .line 12
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->byteValue()B

    move-result v3

    const/4 v5, 0x3

    aput-byte v3, v0, v5

    .line 13
    invoke-static {p0, v4, v0, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method

.method public static c([B)[B
    .locals 11

    .line 1
    array-length v0, p0

    .line 2
    new-array v1, v0, [B

    const/4 v2, 0x0

    .line 3
    invoke-static {p0, v2, v1, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 4
    rem-int/lit8 p0, v0, 0x5

    add-int/lit8 p0, p0, 0x7

    const/4 v3, 0x0

    :goto_0
    shl-int/lit8 v4, p0, 0x1

    add-int/2addr v4, v3

    if-ge v4, v0, :cond_1

    .line 7
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->byteValue()B

    move-result v5

    const/4 v6, 0x0

    :goto_1
    if-ge v6, p0, :cond_0

    add-int v7, v3, v6

    .line 9
    aget-byte v8, v1, v7

    add-int v9, v3, p0

    add-int/2addr v9, v6

    .line 10
    aget-byte v10, v1, v9

    xor-int/2addr v10, v5

    int-to-byte v10, v10

    aput-byte v10, v1, v7

    xor-int v7, v8, v5

    int-to-byte v7, v7

    .line 11
    aput-byte v7, v1, v9

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_0
    move v3, v4

    goto :goto_0

    :cond_1
    return-object v1
.end method


# virtual methods
.method public a(Ljava/lang/String;ILjava/lang/String;)V
    .locals 3

    .line 11
    invoke-virtual {p0}, Lc/t/m/g/k0;->a()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 12
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    .line 13
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-string v2, "yyyy-MM-dd kk:mm:ss"

    invoke-static {v2, v0, v1}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;J)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 14
    const-string v0, ":"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 15
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 17
    iget-object p1, p0, Lc/t/m/g/k0;->c:Landroid/os/Handler;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x1

    const/4 v0, 0x0

    invoke-static {p1, p3, v0, v0, p2}, Lc/t/m/g/n4;->b(Landroid/os/Handler;IIILjava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public final a()Z
    .locals 1

    .line 10
    iget-boolean v0, p0, Lc/t/m/g/k0;->a:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lc/t/m/g/k0;->c:Landroid/os/Handler;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

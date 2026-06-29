.class public Lc/t/m/g/y3;
.super Ljava/lang/Object;
.source "TML"


# direct methods
.method public static a(Ljava/io/File;Ljava/io/File;Z)Z
    .locals 11

    const-string v0, "CompressUtil"

    .line 13
    invoke-static {}, Lc/t/m/g/m3;->a()Lc/t/m/g/m3;

    move-result-object v1

    const/16 v2, 0x800

    invoke-virtual {v1, v2}, Lc/t/m/g/m3;->a(I)[B

    move-result-object v1

    const/4 v2, 0x0

    .line 15
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v3

    .line 16
    new-instance v5, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ".tmp"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 17
    new-instance v6, Ljava/util/zip/GZIPOutputStream;

    new-instance v7, Ljava/io/FileOutputStream;

    invoke-direct {v7, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v6, v7}, Ljava/util/zip/GZIPOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 18
    new-instance v7, Ljava/io/FileInputStream;

    invoke-direct {v7, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 20
    :goto_0
    invoke-virtual {v7, v1}, Ljava/io/FileInputStream;->read([B)I

    move-result v8

    const/4 v9, -0x1

    if-eq v8, v9, :cond_0

    .line 21
    invoke-virtual {v6, v1, v2, v8}, Ljava/util/zip/GZIPOutputStream;->write([BII)V

    goto :goto_0

    .line 23
    :cond_0
    invoke-virtual {v7}, Ljava/io/FileInputStream;->close()V

    .line 24
    invoke-virtual {v6}, Ljava/util/zip/GZIPOutputStream;->close()V

    if-eqz p2, :cond_1

    .line 26
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 28
    :cond_1
    invoke-virtual {v5, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 29
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v5

    .line 30
    sget-object p2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v7, "compressFileGzip:%s,%d,%s,%d,%.2f"

    .line 31
    :try_start_1
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    long-to-double v5, v5

    long-to-double v3, v3

    div-double/2addr v5, v3

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    const/4 v4, 0x5

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v8, v4, v2

    const/4 v5, 0x1

    aput-object v9, v4, v5

    const/4 v6, 0x2

    aput-object p1, v4, v6

    const/4 p1, 0x3

    aput-object v10, v4, p1

    const/4 p1, 0x4

    aput-object v3, v4, p1

    .line 32
    invoke-static {p2, v7, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 39
    invoke-static {}, Lc/t/m/g/m3;->a()Lc/t/m/g/m3;

    move-result-object p0

    invoke-virtual {p0, v1}, Lc/t/m/g/m3;->a([B)V

    return v5

    :catchall_0
    move-exception p1

    .line 40
    :try_start_2
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "compressFileGzip failed:"

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ","

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-virtual {p2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, "."

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0, p1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 43
    invoke-static {}, Lc/t/m/g/m3;->a()Lc/t/m/g/m3;

    move-result-object p0

    invoke-virtual {p0, v1}, Lc/t/m/g/m3;->a([B)V

    return v2

    :catchall_1
    move-exception p0

    invoke-static {}, Lc/t/m/g/m3;->a()Lc/t/m/g/m3;

    move-result-object p1

    invoke-virtual {p1, v1}, Lc/t/m/g/m3;->a([B)V

    .line 44
    throw p0
.end method

.method public static a([B)[B
    .locals 2

    .line 1
    invoke-static {p0}, Lc/t/m/g/a5;->a(Ljava/lang/Object;)V

    .line 4
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 5
    new-instance v1, Ljava/util/zip/GZIPOutputStream;

    invoke-direct {v1, v0}, Ljava/util/zip/GZIPOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 6
    invoke-virtual {v1, p0}, Ljava/util/zip/GZIPOutputStream;->write([B)V

    .line 7
    invoke-virtual {v1}, Ljava/util/zip/GZIPOutputStream;->close()V

    .line 8
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    .line 9
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    const-string v0, "CompressUtil"

    const-string v1, "compressGzip failed."

    .line 11
    invoke-static {v0, v1, p0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 12
    sget-object p0, Lc/t/m/g/r3;->a:[B

    return-object p0
.end method

.method public static b([B)[B
    .locals 5

    .line 1
    invoke-static {p0}, Lc/t/m/g/a5;->a(Ljava/lang/Object;)V

    .line 2
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 3
    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 4
    invoke-static {}, Lc/t/m/g/m3;->a()Lc/t/m/g/m3;

    move-result-object p0

    const/16 v2, 0x200

    invoke-virtual {p0, v2}, Lc/t/m/g/m3;->a(I)[B

    move-result-object p0

    .line 7
    :try_start_0
    new-instance v2, Ljava/util/zip/GZIPInputStream;

    invoke-direct {v2, v1}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 9
    :goto_0
    :try_start_1
    invoke-virtual {v2, p0}, Ljava/util/zip/GZIPInputStream;->read([B)I

    move-result v3

    if-ltz v3, :cond_0

    const/4 v4, 0x0

    .line 10
    invoke-virtual {v0, p0, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 16
    :cond_0
    invoke-static {v2}, Lc/t/m/g/p4;->a(Ljava/io/Closeable;)V

    .line 18
    invoke-static {}, Lc/t/m/g/m3;->a()Lc/t/m/g/m3;

    move-result-object v2

    invoke-virtual {v2, p0}, Lc/t/m/g/m3;->a([B)V

    .line 19
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    .line 20
    invoke-static {v1}, Lc/t/m/g/p4;->a(Ljava/io/Closeable;)V

    .line 21
    invoke-static {v0}, Lc/t/m/g/p4;->a(Ljava/io/Closeable;)V

    return-object p0

    :catchall_0
    move-exception p0

    goto :goto_1

    :catchall_1
    move-exception p0

    const/4 v2, 0x0

    :goto_1
    :try_start_2
    const-string v0, "CompressUtil"

    const-string v1, "uncompressGzip failed."

    .line 22
    invoke-static {v0, v1, p0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 23
    sget-object p0, Lc/t/m/g/r3;->a:[B
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 25
    invoke-static {v2}, Lc/t/m/g/p4;->a(Ljava/io/Closeable;)V

    return-object p0

    :catchall_2
    move-exception p0

    invoke-static {v2}, Lc/t/m/g/p4;->a(Ljava/io/Closeable;)V

    .line 26
    throw p0
.end method

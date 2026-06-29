.class public final Lcom/amap/api/col/3sl/bv;
.super Ljava/lang/Object;
.source "UnZipFile.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3sl/bv$a;,
        Lcom/amap/api/col/3sl/bv$c;,
        Lcom/amap/api/col/3sl/bv$b;
    }
.end annotation


# instance fields
.field private a:Lcom/amap/api/col/3sl/bv$b;


# direct methods
.method public constructor <init>(Lcom/amap/api/col/3sl/bs;Lcom/amap/api/col/3sl/br;)V
    .locals 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    new-instance v0, Lcom/amap/api/col/3sl/bv$b;

    invoke-direct {v0, p1, p2}, Lcom/amap/api/col/3sl/bv$b;-><init>(Lcom/amap/api/col/3sl/bs;Lcom/amap/api/col/3sl/br;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/bv;->a:Lcom/amap/api/col/3sl/bv$b;

    return-void
.end method

.method private static a(Ljava/io/File;Ljava/util/zip/ZipInputStream;JJLcom/amap/api/col/3sl/bv$c;Lcom/amap/api/col/3sl/bv$a;)I
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 303
    new-instance v0, Ljava/io/BufferedOutputStream;

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    const/16 p0, 0x400

    new-array v1, p0, [B

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 309
    :cond_0
    :goto_0
    invoke-virtual {p1, v1, v2, p0}, Ljava/util/zip/ZipInputStream;->read([BII)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_3

    if-eqz p7, :cond_1

    .line 310
    iget-boolean v5, p7, Lcom/amap/api/col/3sl/bv$a;->a:Z

    if-eqz v5, :cond_1

    .line 311
    invoke-virtual {v0}, Ljava/io/BufferedOutputStream;->close()V

    return v3

    .line 314
    :cond_1
    invoke-virtual {v0, v1, v2, v4}, Ljava/io/BufferedOutputStream;->write([BII)V

    add-int/2addr v3, v4

    const-wide/16 v4, 0x0

    cmp-long v6, p4, v4

    if-lez v6, :cond_0

    if-eqz p6, :cond_0

    int-to-long v4, v3

    add-long/2addr v4, p2

    const-wide/16 v6, 0x64

    mul-long v4, v4, v6

    .line 317
    div-long/2addr v4, p4

    if-eqz p7, :cond_2

    .line 319
    iget-boolean v6, p7, Lcom/amap/api/col/3sl/bv$a;->a:Z

    if-nez v6, :cond_0

    .line 320
    :cond_2
    invoke-interface {p6, v4, v5}, Lcom/amap/api/col/3sl/bv$c;->a(J)V

    goto :goto_0

    .line 324
    :cond_3
    invoke-virtual {v0}, Ljava/io/BufferedOutputStream;->close()V

    return v3
.end method

.method private static a(Lcom/amap/api/col/3sl/bv$b;)V
    .locals 5

    if-nez p0, :cond_0

    return-void

    .line 59
    :cond_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/bv$b;->d()Lcom/amap/api/col/3sl/br;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 61
    invoke-interface {v0}, Lcom/amap/api/col/3sl/br;->p()V

    .line 66
    :cond_1
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/bv$b;->a()Ljava/lang/String;

    move-result-object v1

    .line 68
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/bv$b;->b()Ljava/lang/String;

    move-result-object v2

    .line 70
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_c

    .line 71
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_0

    .line 84
    :cond_2
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 86
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_5

    .line 87
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/bv$b;->e()Lcom/amap/api/col/3sl/bv$a;

    move-result-object p0

    iget-boolean p0, p0, Lcom/amap/api/col/3sl/bv$a;->a:Z

    if-eqz p0, :cond_3

    if-eqz v0, :cond_4

    .line 89
    invoke-interface {v0}, Lcom/amap/api/col/3sl/br;->r()V

    return-void

    :cond_3
    if-eqz v0, :cond_4

    .line 93
    invoke-interface {v0}, Lcom/amap/api/col/3sl/br;->q()V

    :cond_4
    return-void

    .line 99
    :cond_5
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 100
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_6

    .line 101
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 106
    :cond_6
    new-instance v2, Lcom/amap/api/col/3sl/bv$1;

    invoke-direct {v2, v0}, Lcom/amap/api/col/3sl/bv$1;-><init>(Lcom/amap/api/col/3sl/br;)V

    .line 129
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/bv$b;->e()Lcom/amap/api/col/3sl/bv$a;

    move-result-object v4

    iget-boolean v4, v4, Lcom/amap/api/col/3sl/bv$a;->a:Z

    if-eqz v4, :cond_7

    if-eqz v0, :cond_7

    .line 131
    invoke-interface {v0}, Lcom/amap/api/col/3sl/br;->r()V

    .line 134
    :cond_7
    invoke-static {v3, v1, v2, p0}, Lcom/amap/api/col/3sl/bv;->a(Ljava/io/File;Ljava/io/File;Lcom/amap/api/col/3sl/bv$c;Lcom/amap/api/col/3sl/bv$b;)V

    .line 135
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/bv$b;->e()Lcom/amap/api/col/3sl/bv$a;

    move-result-object v1

    iget-boolean v1, v1, Lcom/amap/api/col/3sl/bv$a;->a:Z

    if-eqz v1, :cond_8

    if-eqz v0, :cond_9

    .line 137
    invoke-interface {v0}, Lcom/amap/api/col/3sl/br;->r()V

    return-void

    :cond_8
    if-eqz v0, :cond_9

    .line 141
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/bv$b;->c()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/amap/api/col/3sl/br;->b(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_9
    return-void

    :catchall_0
    nop

    .line 145
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/bv$b;->e()Lcom/amap/api/col/3sl/bv$a;

    move-result-object p0

    iget-boolean p0, p0, Lcom/amap/api/col/3sl/bv$a;->a:Z

    if-eqz p0, :cond_a

    if-eqz v0, :cond_b

    .line 147
    invoke-interface {v0}, Lcom/amap/api/col/3sl/br;->r()V

    return-void

    :cond_a
    if-eqz v0, :cond_b

    .line 151
    invoke-interface {v0}, Lcom/amap/api/col/3sl/br;->q()V

    :cond_b
    return-void

    .line 72
    :cond_c
    :goto_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/bv$b;->e()Lcom/amap/api/col/3sl/bv$a;

    move-result-object p0

    iget-boolean p0, p0, Lcom/amap/api/col/3sl/bv$a;->a:Z

    if-eqz p0, :cond_d

    if-eqz v0, :cond_e

    .line 74
    invoke-interface {v0}, Lcom/amap/api/col/3sl/br;->r()V

    return-void

    :cond_d
    if-eqz v0, :cond_e

    .line 78
    invoke-interface {v0}, Lcom/amap/api/col/3sl/br;->q()V

    :cond_e
    return-void
.end method

.method private static a(Ljava/io/File;)V
    .locals 1

    .line 338
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p0

    .line 339
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    .line 342
    invoke-static {p0}, Lcom/amap/api/col/3sl/bv;->a(Ljava/io/File;)V

    .line 343
    invoke-virtual {p0}, Ljava/io/File;->mkdir()Z

    :cond_0
    return-void
.end method

.method private static a(Ljava/io/File;Ljava/io/File;Lcom/amap/api/col/3sl/bv$c;Lcom/amap/api/col/3sl/bv$b;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 170
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 171
    invoke-virtual {p3}, Lcom/amap/api/col/3sl/bv$b;->e()Lcom/amap/api/col/3sl/bv$a;

    move-result-object v6

    const-wide/16 v1, 0x0

    .line 178
    :try_start_0
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 179
    new-instance v4, Ljava/util/zip/CheckedInputStream;

    new-instance v5, Ljava/util/zip/CRC32;

    invoke-direct {v5}, Ljava/util/zip/CRC32;-><init>()V

    invoke-direct {v4, v3, v5}, Ljava/util/zip/CheckedInputStream;-><init>(Ljava/io/InputStream;Ljava/util/zip/Checksum;)V

    .line 182
    new-instance v5, Ljava/util/zip/ZipInputStream;

    invoke-direct {v5, v4}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    .line 186
    :goto_0
    invoke-virtual {v5}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v7

    if-eqz v7, :cond_3

    if-eqz v6, :cond_0

    .line 187
    iget-boolean v8, v6, Lcom/amap/api/col/3sl/bv$a;->a:Z

    if-eqz v8, :cond_0

    .line 188
    invoke-virtual {v5}, Ljava/util/zip/ZipInputStream;->closeEntry()V

    .line 189
    invoke-virtual {v5}, Ljava/util/zip/ZipInputStream;->close()V

    .line 190
    invoke-virtual {v4}, Ljava/util/zip/CheckedInputStream;->close()V

    .line 191
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    goto :goto_1

    .line 194
    :cond_0
    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v8

    if-nez v8, :cond_2

    .line 195
    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v8

    .line 196
    invoke-static {v8}, Lcom/amap/api/col/3sl/bv;->a(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_1

    .line 197
    invoke-interface {p2}, Lcom/amap/api/col/3sl/bv$c;->a()V

    goto :goto_1

    .line 200
    :cond_1
    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v8

    const-string v9, ";"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 202
    :cond_2
    invoke-virtual {v7}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v7

    add-long/2addr v1, v7

    .line 205
    invoke-virtual {v5}, Ljava/util/zip/ZipInputStream;->closeEntry()V

    goto :goto_0

    .line 207
    :cond_3
    :goto_1
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Lcom/amap/api/col/3sl/bv$b;->a(Ljava/lang/String;)V

    .line 208
    invoke-virtual {v5}, Ljava/util/zip/ZipInputStream;->close()V

    .line 209
    invoke-virtual {v4}, Ljava/util/zip/CheckedInputStream;->close()V

    .line 210
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p3

    .line 212
    invoke-virtual {p3}, Ljava/lang/Exception;->printStackTrace()V

    :goto_2
    move-wide v3, v1

    .line 217
    new-instance p3, Ljava/io/FileInputStream;

    invoke-direct {p3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 218
    new-instance p0, Ljava/util/zip/CheckedInputStream;

    new-instance v0, Ljava/util/zip/CRC32;

    invoke-direct {v0}, Ljava/util/zip/CRC32;-><init>()V

    invoke-direct {p0, p3, v0}, Ljava/util/zip/CheckedInputStream;-><init>(Ljava/io/InputStream;Ljava/util/zip/Checksum;)V

    .line 219
    new-instance v0, Ljava/util/zip/ZipInputStream;

    invoke-direct {v0, p0}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    move-object v1, p1

    move-object v2, v0

    move-object v5, p2

    .line 220
    invoke-static/range {v1 .. v6}, Lcom/amap/api/col/3sl/bv;->a(Ljava/io/File;Ljava/util/zip/ZipInputStream;JLcom/amap/api/col/3sl/bv$c;Lcom/amap/api/col/3sl/bv$a;)V

    .line 221
    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->close()V

    .line 222
    invoke-virtual {p0}, Ljava/util/zip/CheckedInputStream;->close()V

    .line 223
    invoke-virtual {p3}, Ljava/io/FileInputStream;->close()V

    return-void
.end method

.method private static a(Ljava/io/File;Ljava/util/zip/ZipInputStream;JLcom/amap/api/col/3sl/bv$c;Lcom/amap/api/col/3sl/bv$a;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v8, 0x0

    .line 240
    :goto_0
    invoke-virtual {p1}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v0

    if-eqz v0, :cond_4

    if-eqz p5, :cond_0

    .line 241
    iget-boolean v1, p5, Lcom/amap/api/col/3sl/bv$a;->a:Z

    if-eqz v1, :cond_0

    .line 242
    invoke-virtual {p1}, Ljava/util/zip/ZipInputStream;->closeEntry()V

    return-void

    .line 246
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 248
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/amap/api/col/3sl/bv;->a(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    if-eqz p4, :cond_1

    .line 250
    invoke-interface {p4}, Lcom/amap/api/col/3sl/bv$c;->a()V

    :cond_1
    return-void

    .line 257
    :cond_2
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 260
    invoke-static {v2}, Lcom/amap/api/col/3sl/bv;->a(Ljava/io/File;)V

    .line 262
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 263
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    goto :goto_1

    :cond_3
    int-to-long v3, v8

    move-object v0, v2

    move-object v1, p1

    move-wide v2, v3

    move-wide v4, p2

    move-object v6, p4

    move-object v7, p5

    .line 267
    invoke-static/range {v0 .. v7}, Lcom/amap/api/col/3sl/bv;->a(Ljava/io/File;Ljava/util/zip/ZipInputStream;JJLcom/amap/api/col/3sl/bv$c;Lcom/amap/api/col/3sl/bv$a;)I

    move-result v0

    add-int/2addr v8, v0

    .line 272
    :goto_1
    invoke-virtual {p1}, Ljava/util/zip/ZipInputStream;->closeEntry()V

    goto :goto_0

    :cond_4
    return-void
.end method

.method private static a(Ljava/lang/String;)Z
    .locals 1

    const-string v0, ".."

    .line 283
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "\\"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "%"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public final a()V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/bv;->a:Lcom/amap/api/col/3sl/bv$b;

    if-eqz v0, :cond_0

    .line 40
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/bv$b;->f()V

    :cond_0
    return-void
.end method

.method public final b()V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/bv;->a:Lcom/amap/api/col/3sl/bv$b;

    if-eqz v0, :cond_0

    .line 46
    invoke-static {v0}, Lcom/amap/api/col/3sl/bv;->a(Lcom/amap/api/col/3sl/bv$b;)V

    :cond_0
    return-void
.end method

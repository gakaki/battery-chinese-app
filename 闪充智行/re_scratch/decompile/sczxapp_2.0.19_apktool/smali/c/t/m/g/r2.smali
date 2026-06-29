.class public Lc/t/m/g/r2;
.super Ljava/lang/Object;
.source "TML"


# instance fields
.field public final a:[B

.field public b:Ljava/io/File;

.field public c:Ljava/io/FileOutputStream;

.field public d:Ljava/io/BufferedOutputStream;

.field public e:Ljava/lang/StringBuilder;

.field public f:Lc/t/m/g/s2;

.field public g:Ljava/lang/String;

.field public h:I

.field public i:Z

.field public j:J

.field public k:Ljava/lang/String;

.field public l:Z

.field public m:Z

.field public n:I

.field public o:I


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x1400

    .line 1
    invoke-direct {p0, p1, v0}, Lc/t/m/g/r2;-><init>(Ljava/io/File;I)V

    return-void
.end method

.method public constructor <init>(Ljava/io/File;I)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 3
    new-array v1, v0, [B

    iput-object v1, p0, Lc/t/m/g/r2;->a:[B

    .line 13
    const-string v1, ""

    iput-object v1, p0, Lc/t/m/g/r2;->g:Ljava/lang/String;

    .line 14
    iput v0, p0, Lc/t/m/g/r2;->h:I

    .line 17
    iput-boolean v0, p0, Lc/t/m/g/r2;->i:Z

    const-wide v2, 0x7fffffffffffffffL

    .line 18
    iput-wide v2, p0, Lc/t/m/g/r2;->j:J

    .line 19
    iput-object v1, p0, Lc/t/m/g/r2;->k:Ljava/lang/String;

    .line 20
    iput-boolean v0, p0, Lc/t/m/g/r2;->l:Z

    .line 21
    iput-boolean v0, p0, Lc/t/m/g/r2;->m:Z

    const/4 v1, 0x1

    .line 22
    iput v1, p0, Lc/t/m/g/r2;->n:I

    .line 61
    iput v0, p0, Lc/t/m/g/r2;->o:I

    .line 62
    invoke-virtual {p0, p1, p2}, Lc/t/m/g/r2;->a(Ljava/io/File;I)V

    return-void
.end method

.method public static synthetic a(Lc/t/m/g/r2;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/r2;->k:Ljava/lang/String;

    return-object p0
.end method


# virtual methods
.method public a()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 47
    iget-object v0, p0, Lc/t/m/g/r2;->a:[B

    monitor-enter v0

    .line 48
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/r2;->d:Ljava/io/BufferedOutputStream;

    if-nez v1, :cond_0

    .line 49
    monitor-exit v0

    return-void

    .line 51
    :cond_0
    iget-object v1, p0, Lc/t/m/g/r2;->e:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "UTF-8"

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {p0, v1}, Lc/t/m/g/r2;->a([B)V

    .line 52
    iget-object v1, p0, Lc/t/m/g/r2;->e:Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 54
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_1

    const-string v1, "FileWriterWrapper"

    .line 55
    :try_start_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lc/t/m/g/r2;->b:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " close(). length="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lc/t/m/g/r2;->b:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 56
    :cond_1
    iget-object v1, p0, Lc/t/m/g/r2;->d:Ljava/io/BufferedOutputStream;

    invoke-virtual {v1}, Ljava/io/BufferedOutputStream;->close()V

    .line 57
    iget-object v1, p0, Lc/t/m/g/r2;->c:Ljava/io/FileOutputStream;

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 58
    iget-boolean v1, p0, Lc/t/m/g/r2;->i:Z

    if-eqz v1, :cond_2

    iget-boolean v1, p0, Lc/t/m/g/r2;->l:Z

    if-eqz v1, :cond_2

    .line 59
    invoke-virtual {p0}, Lc/t/m/g/r2;->c()V

    :cond_2
    const/4 v1, 0x1

    .line 61
    iput v1, p0, Lc/t/m/g/r2;->n:I

    const/4 v1, 0x0

    .line 62
    iput-object v1, p0, Lc/t/m/g/r2;->d:Ljava/io/BufferedOutputStream;

    .line 63
    iput-object v1, p0, Lc/t/m/g/r2;->c:Ljava/io/FileOutputStream;

    .line 64
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public a(Lc/t/m/g/s2;)V
    .locals 1

    .line 65
    iget-object v0, p0, Lc/t/m/g/r2;->a:[B

    monitor-enter v0

    .line 66
    :try_start_0
    iput-object p1, p0, Lc/t/m/g/r2;->f:Lc/t/m/g/s2;

    .line 67
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public final a(Ljava/io/File;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 2
    iput-object p1, p0, Lc/t/m/g/r2;->b:Ljava/io/File;

    if-nez p1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    .line 3
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_1

    .line 4
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_2

    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    .line 7
    :cond_2
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lc/t/m/g/r2;->g:Ljava/lang/String;

    .line 8
    iput p2, p0, Lc/t/m/g/r2;->h:I

    .line 9
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 10
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "create file:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",bufSize:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FileWriterWrapper"

    invoke-static {v1, v0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 11
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p2}, Ljava/lang/StringBuilder;-><init>(I)V

    iput-object v0, p0, Lc/t/m/g/r2;->e:Ljava/lang/StringBuilder;

    .line 13
    new-instance p2, Ljava/io/FileOutputStream;

    const/4 v0, 0x1

    invoke-direct {p2, p1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    iput-object p2, p0, Lc/t/m/g/r2;->c:Ljava/io/FileOutputStream;

    .line 14
    new-instance p1, Ljava/io/BufferedOutputStream;

    iget-object p2, p0, Lc/t/m/g/r2;->c:Ljava/io/FileOutputStream;

    const/16 v0, 0x1400

    invoke-direct {p1, p2, v0}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    iput-object p1, p0, Lc/t/m/g/r2;->d:Ljava/io/BufferedOutputStream;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 15
    iget-object v0, p0, Lc/t/m/g/r2;->a:[B

    monitor-enter v0

    .line 16
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/r2;->e:Ljava/lang/StringBuilder;

    if-eqz v1, :cond_0

    .line 17
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 18
    iget-object p1, p0, Lc/t/m/g/r2;->e:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    iget v1, p0, Lc/t/m/g/r2;->h:I

    if-lt p1, v1, :cond_0

    .line 19
    iget-object p1, p0, Lc/t/m/g/r2;->e:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "UTF-8"

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lc/t/m/g/r2;->a([B)V

    .line 20
    iget-object p1, p0, Lc/t/m/g/r2;->e:Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 23
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public a([B)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 24
    iget-object v0, p0, Lc/t/m/g/r2;->a:[B

    monitor-enter v0

    .line 25
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/r2;->d:Ljava/io/BufferedOutputStream;

    if-nez v1, :cond_0

    .line 26
    monitor-exit v0

    return-void

    .line 28
    :cond_0
    iget-object v1, p0, Lc/t/m/g/r2;->f:Lc/t/m/g/s2;

    if-nez v1, :cond_1

    move-object v1, p1

    goto :goto_0

    :cond_1
    invoke-interface {v1, p1}, Lc/t/m/g/s2;->a([B)[B

    move-result-object v1

    .line 29
    :goto_0
    iget-object v2, p0, Lc/t/m/g/r2;->d:Ljava/io/BufferedOutputStream;

    invoke-virtual {v2, v1}, Ljava/io/BufferedOutputStream;->write([B)V

    .line 31
    iget-boolean v1, p0, Lc/t/m/g/r2;->i:Z

    if-eqz v1, :cond_3

    .line 32
    iget v1, p0, Lc/t/m/g/r2;->o:I

    array-length p1, p1

    add-int/2addr v1, p1

    iput v1, p0, Lc/t/m/g/r2;->o:I

    const/16 p1, 0x1400

    if-lt v1, p1, :cond_3

    const/4 p1, 0x0

    .line 34
    iput p1, p0, Lc/t/m/g/r2;->o:I

    .line 36
    invoke-virtual {p0}, Lc/t/m/g/r2;->b()Ljava/io/File;

    move-result-object p1

    if-nez p1, :cond_2

    const-wide/16 v1, 0x0

    goto :goto_1

    .line 37
    :cond_2
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v1

    .line 38
    :goto_1
    iget-wide v3, p0, Lc/t/m/g/r2;->j:J

    cmp-long p1, v1, v3

    if-ltz p1, :cond_3

    .line 39
    iget-object p1, p0, Lc/t/m/g/r2;->d:Ljava/io/BufferedOutputStream;

    invoke-virtual {p1}, Ljava/io/BufferedOutputStream;->close()V

    .line 40
    iget-object p1, p0, Lc/t/m/g/r2;->c:Ljava/io/FileOutputStream;

    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V

    .line 41
    invoke-virtual {p0}, Lc/t/m/g/r2;->c()V

    .line 42
    new-instance p1, Ljava/io/File;

    iget-object v1, p0, Lc/t/m/g/r2;->g:Ljava/lang/String;

    invoke-direct {p1, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lc/t/m/g/r2;->h:I

    invoke-virtual {p0, p1, v1}, Lc/t/m/g/r2;->a(Ljava/io/File;I)V

    .line 46
    :cond_3
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public b()Ljava/io/File;
    .locals 2

    .line 1
    iget-object v0, p0, Lc/t/m/g/r2;->a:[B

    monitor-enter v0

    .line 2
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/r2;->b:Ljava/io/File;

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    .line 3
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public final c()V
    .locals 5

    .line 1
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lc/t/m/g/r2;->g:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lc/t/m/g/r2;->n:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lc/t/m/g/r2;->k:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2
    :goto_0
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 3
    iget v0, p0, Lc/t/m/g/r2;->n:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lc/t/m/g/r2;->n:I

    .line 4
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lc/t/m/g/r2;->g:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lc/t/m/g/r2;->n:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lc/t/m/g/r2;->k:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_0

    .line 7
    :cond_0
    iget-object v1, p0, Lc/t/m/g/r2;->b:Ljava/io/File;

    invoke-virtual {v1, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v1

    .line 8
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v2

    const-string v3, "FileWriterWrapper"

    if-eqz v2, :cond_1

    .line 9
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "rename "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lc/t/m/g/r2;->b:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " to "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ": "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 11
    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 12
    iget-boolean v1, p0, Lc/t/m/g/r2;->m:Z

    if-eqz v1, :cond_3

    invoke-static {v0}, Lc/t/m/g/b5;->a(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 13
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 14
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "compress file: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 15
    :cond_2
    new-instance v1, Lc/t/m/g/r2$a;

    invoke-direct {v1, p0, v0}, Lc/t/m/g/r2$a;-><init>(Lc/t/m/g/r2;Ljava/lang/String;)V

    invoke-static {v1}, Lc/t/m/g/h5;->a(Lc/t/m/g/r4;)V

    .line 27
    :cond_3
    iget v0, p0, Lc/t/m/g/r2;->n:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lc/t/m/g/r2;->n:I

    return-void
.end method

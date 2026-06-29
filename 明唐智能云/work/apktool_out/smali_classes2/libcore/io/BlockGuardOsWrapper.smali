.class public Llibcore/io/BlockGuardOsWrapper;
.super Llibcore/io/BlockGuardOs;
.source "BlockGuardOsWrapper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Llibcore/io/BlockGuardOsWrapper$FDNewListener;,
        Llibcore/io/BlockGuardOsWrapper$IOEventListener;
    }
.end annotation


# static fields
.field private static sInstance:Llibcore/io/BlockGuardOsWrapper;


# instance fields
.field private mFDNewListener:Llibcore/io/BlockGuardOsWrapper$FDNewListener;

.field private mIOEventListener:Llibcore/io/BlockGuardOsWrapper$IOEventListener;


# direct methods
.method private constructor <init>(Llibcore/io/Os;)V
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Llibcore/io/BlockGuardOs;-><init>(Llibcore/io/Os;)V

    return-void
.end method

.method public static declared-synchronized instance()Llibcore/io/BlockGuardOsWrapper;
    .locals 8

    const-class v0, Llibcore/io/BlockGuardOsWrapper;

    monitor-enter v0

    .line 49
    :try_start_0
    sget-object v1, Llibcore/io/BlockGuardOsWrapper;->sInstance:Llibcore/io/BlockGuardOsWrapper;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v1, :cond_4

    const/4 v1, 0x0

    .line 52
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    const-string v3, "libcore.io.Libcore"

    const-string v4, "os"

    invoke-static {v2, v3, v4}, Lcom/ali/telescope/util/f;->a(Ljava/lang/ClassLoader;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x1

    .line 53
    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 54
    invoke-virtual {v2, v1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    .line 55
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v5
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v6, v1

    :goto_0
    if-eqz v5, :cond_1

    :try_start_2
    const-string v7, "os"

    .line 60
    invoke-virtual {v5, v7}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v6, :cond_0

    goto :goto_1

    :catch_0
    move-exception v7

    .line 65
    :try_start_3
    invoke-virtual {v7}, Ljava/lang/Exception;->printStackTrace()V

    .line 67
    :cond_0
    invoke-virtual {v5}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v5

    goto :goto_0

    :cond_1
    :goto_1
    if-eqz v6, :cond_2

    .line 73
    invoke-virtual {v6, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 74
    invoke-virtual {v6, v4}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Llibcore/io/Os;

    .line 75
    new-instance v4, Llibcore/io/BlockGuardOsWrapper;

    invoke-direct {v4, v3}, Llibcore/io/BlockGuardOsWrapper;-><init>(Llibcore/io/Os;)V

    sput-object v4, Llibcore/io/BlockGuardOsWrapper;->sInstance:Llibcore/io/BlockGuardOsWrapper;

    .line 76
    invoke-virtual {v2, v1, v4}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 81
    :cond_2
    :try_start_4
    sget-object v2, Llibcore/io/BlockGuardOsWrapper;->sInstance:Llibcore/io/BlockGuardOsWrapper;

    if-nez v2, :cond_4

    .line 82
    new-instance v2, Llibcore/io/BlockGuardOsWrapper;

    invoke-direct {v2, v1}, Llibcore/io/BlockGuardOsWrapper;-><init>(Llibcore/io/Os;)V

    :goto_2
    sput-object v2, Llibcore/io/BlockGuardOsWrapper;->sInstance:Llibcore/io/BlockGuardOsWrapper;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_4

    :catchall_0
    move-exception v2

    goto :goto_3

    :catch_1
    move-exception v2

    .line 79
    :try_start_5
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 81
    :try_start_6
    sget-object v2, Llibcore/io/BlockGuardOsWrapper;->sInstance:Llibcore/io/BlockGuardOsWrapper;

    if-nez v2, :cond_4

    .line 82
    new-instance v2, Llibcore/io/BlockGuardOsWrapper;

    invoke-direct {v2, v1}, Llibcore/io/BlockGuardOsWrapper;-><init>(Llibcore/io/Os;)V

    goto :goto_2

    .line 81
    :goto_3
    sget-object v3, Llibcore/io/BlockGuardOsWrapper;->sInstance:Llibcore/io/BlockGuardOsWrapper;

    if-nez v3, :cond_3

    .line 82
    new-instance v3, Llibcore/io/BlockGuardOsWrapper;

    invoke-direct {v3, v1}, Llibcore/io/BlockGuardOsWrapper;-><init>(Llibcore/io/Os;)V

    sput-object v3, Llibcore/io/BlockGuardOsWrapper;->sInstance:Llibcore/io/BlockGuardOsWrapper;

    :cond_3
    throw v2

    .line 87
    :cond_4
    :goto_4
    sget-object v1, Llibcore/io/BlockGuardOsWrapper;->sInstance:Llibcore/io/BlockGuardOsWrapper;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    monitor-exit v0

    return-object v1

    :catchall_1
    move-exception v1

    monitor-exit v0

    throw v1
.end method


# virtual methods
.method public chmod(Ljava/lang/String;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 93
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 94
    invoke-super {p0, p1, p2}, Llibcore/io/BlockGuardOs;->chmod(Ljava/lang/String;I)V

    .line 95
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    .line 96
    iget-object v2, p0, Llibcore/io/BlockGuardOsWrapper;->mIOEventListener:Llibcore/io/BlockGuardOsWrapper$IOEventListener;

    if-eqz v2, :cond_0

    sub-long/2addr p1, v0

    long-to-int p2, p1

    .line 97
    invoke-interface {v2, p2}, Llibcore/io/BlockGuardOsWrapper$IOEventListener;->onWriteToDisk(I)V

    :cond_0
    return-void
.end method

.method public chown(Ljava/lang/String;II)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 104
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 105
    invoke-super {p0, p1, p2, p3}, Llibcore/io/BlockGuardOs;->chown(Ljava/lang/String;II)V

    .line 106
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    .line 107
    iget-object p3, p0, Llibcore/io/BlockGuardOsWrapper;->mIOEventListener:Llibcore/io/BlockGuardOsWrapper$IOEventListener;

    if-eqz p3, :cond_0

    sub-long/2addr p1, v0

    long-to-int p2, p1

    .line 108
    invoke-interface {p3, p2}, Llibcore/io/BlockGuardOsWrapper$IOEventListener;->onWriteToDisk(I)V

    :cond_0
    return-void
.end method

.method public close(Ljava/io/FileDescriptor;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 447
    iget-object v0, p0, Llibcore/io/BlockGuardOsWrapper;->mFDNewListener:Llibcore/io/BlockGuardOsWrapper$FDNewListener;

    if-eqz v0, :cond_0

    .line 448
    invoke-interface {v0, p1}, Llibcore/io/BlockGuardOsWrapper$FDNewListener;->onNewFd(Ljava/io/FileDescriptor;)V

    .line 450
    :cond_0
    invoke-super {p0, p1}, Llibcore/io/BlockGuardOs;->close(Ljava/io/FileDescriptor;)V

    return-void
.end method

.method public fchmod(Ljava/io/FileDescriptor;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 114
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 115
    invoke-super {p0, p1, p2}, Llibcore/io/BlockGuardOs;->fchmod(Ljava/io/FileDescriptor;I)V

    .line 116
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    .line 117
    iget-object v2, p0, Llibcore/io/BlockGuardOsWrapper;->mIOEventListener:Llibcore/io/BlockGuardOsWrapper$IOEventListener;

    if-eqz v2, :cond_0

    sub-long/2addr p1, v0

    long-to-int p2, p1

    .line 118
    invoke-interface {v2, p2}, Llibcore/io/BlockGuardOsWrapper$IOEventListener;->onWriteToDisk(I)V

    :cond_0
    return-void
.end method

.method public fchown(Ljava/io/FileDescriptor;II)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 124
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 125
    invoke-super {p0, p1, p2, p3}, Llibcore/io/BlockGuardOs;->fchown(Ljava/io/FileDescriptor;II)V

    .line 126
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    .line 127
    iget-object p3, p0, Llibcore/io/BlockGuardOsWrapper;->mIOEventListener:Llibcore/io/BlockGuardOsWrapper$IOEventListener;

    if-eqz p3, :cond_0

    sub-long/2addr p1, v0

    long-to-int p2, p1

    .line 128
    invoke-interface {p3, p2}, Llibcore/io/BlockGuardOsWrapper$IOEventListener;->onWriteToDisk(I)V

    :cond_0
    return-void
.end method

.method public fdatasync(Ljava/io/FileDescriptor;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 134
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 135
    invoke-super {p0, p1}, Llibcore/io/BlockGuardOs;->fdatasync(Ljava/io/FileDescriptor;)V

    .line 136
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 137
    iget-object p1, p0, Llibcore/io/BlockGuardOsWrapper;->mIOEventListener:Llibcore/io/BlockGuardOsWrapper$IOEventListener;

    if-eqz p1, :cond_0

    sub-long/2addr v2, v0

    long-to-int v0, v2

    .line 138
    invoke-interface {p1, v0}, Llibcore/io/BlockGuardOsWrapper$IOEventListener;->onWriteToDisk(I)V

    :cond_0
    return-void
.end method

.method public fstat(Ljava/io/FileDescriptor;)Landroid/system/StructStat;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 144
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 145
    invoke-super {p0, p1}, Llibcore/io/BlockGuardOs;->fstat(Ljava/io/FileDescriptor;)Landroid/system/StructStat;

    move-result-object p1

    .line 146
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 147
    iget-object v4, p0, Llibcore/io/BlockGuardOsWrapper;->mIOEventListener:Llibcore/io/BlockGuardOsWrapper$IOEventListener;

    if-eqz v4, :cond_0

    sub-long/2addr v2, v0

    long-to-int v0, v2

    .line 148
    invoke-interface {v4, v0}, Llibcore/io/BlockGuardOsWrapper$IOEventListener;->onReadFromDisk(I)V

    :cond_0
    return-object p1
.end method

.method public fstatvfs(Ljava/io/FileDescriptor;)Landroid/system/StructStatVfs;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 155
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 156
    invoke-super {p0, p1}, Llibcore/io/BlockGuardOs;->fstatvfs(Ljava/io/FileDescriptor;)Landroid/system/StructStatVfs;

    move-result-object p1

    .line 157
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 158
    iget-object v4, p0, Llibcore/io/BlockGuardOsWrapper;->mIOEventListener:Llibcore/io/BlockGuardOsWrapper$IOEventListener;

    if-eqz v4, :cond_0

    sub-long/2addr v2, v0

    long-to-int v0, v2

    .line 159
    invoke-interface {v4, v0}, Llibcore/io/BlockGuardOsWrapper$IOEventListener;->onReadFromDisk(I)V

    :cond_0
    return-object p1
.end method

.method public lchown(Ljava/lang/String;II)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 166
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 167
    invoke-super {p0, p1, p2, p3}, Llibcore/io/BlockGuardOs;->lchown(Ljava/lang/String;II)V

    .line 168
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    .line 169
    iget-object p3, p0, Llibcore/io/BlockGuardOsWrapper;->mIOEventListener:Llibcore/io/BlockGuardOsWrapper$IOEventListener;

    if-eqz p3, :cond_0

    sub-long/2addr p1, v0

    long-to-int p2, p1

    .line 170
    invoke-interface {p3, p2}, Llibcore/io/BlockGuardOsWrapper$IOEventListener;->onWriteToDisk(I)V

    :cond_0
    return-void
.end method

.method public link(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 176
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 177
    invoke-super {p0, p1, p2}, Llibcore/io/BlockGuardOs;->link(Ljava/lang/String;Ljava/lang/String;)V

    .line 178
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    .line 179
    iget-object v2, p0, Llibcore/io/BlockGuardOsWrapper;->mIOEventListener:Llibcore/io/BlockGuardOsWrapper$IOEventListener;

    if-eqz v2, :cond_0

    sub-long/2addr p1, v0

    long-to-int p2, p1

    .line 180
    invoke-interface {v2, p2}, Llibcore/io/BlockGuardOsWrapper$IOEventListener;->onWriteToDisk(I)V

    :cond_0
    return-void
.end method

.method public lseek(Ljava/io/FileDescriptor;JI)J
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 186
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 187
    invoke-super {p0, p1, p2, p3, p4}, Llibcore/io/BlockGuardOs;->lseek(Ljava/io/FileDescriptor;JI)J

    move-result-wide p1

    .line 188
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p3

    .line 189
    iget-object v2, p0, Llibcore/io/BlockGuardOsWrapper;->mIOEventListener:Llibcore/io/BlockGuardOsWrapper$IOEventListener;

    if-eqz v2, :cond_0

    sub-long/2addr p3, v0

    long-to-int p4, p3

    .line 190
    invoke-interface {v2, p4}, Llibcore/io/BlockGuardOsWrapper$IOEventListener;->onReadFromDisk(I)V

    :cond_0
    return-wide p1
.end method

.method public lstat(Ljava/lang/String;)Landroid/system/StructStat;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 197
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 198
    invoke-super {p0, p1}, Llibcore/io/BlockGuardOs;->lstat(Ljava/lang/String;)Landroid/system/StructStat;

    move-result-object p1

    .line 199
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 200
    iget-object v4, p0, Llibcore/io/BlockGuardOsWrapper;->mIOEventListener:Llibcore/io/BlockGuardOsWrapper$IOEventListener;

    if-eqz v4, :cond_0

    sub-long/2addr v2, v0

    long-to-int v0, v2

    .line 201
    invoke-interface {v4, v0}, Llibcore/io/BlockGuardOsWrapper$IOEventListener;->onReadFromDisk(I)V

    :cond_0
    return-object p1
.end method

.method public mkdir(Ljava/lang/String;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 208
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 209
    invoke-super {p0, p1, p2}, Llibcore/io/BlockGuardOs;->mkdir(Ljava/lang/String;I)V

    .line 210
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    .line 211
    iget-object v2, p0, Llibcore/io/BlockGuardOsWrapper;->mIOEventListener:Llibcore/io/BlockGuardOsWrapper$IOEventListener;

    if-eqz v2, :cond_0

    sub-long/2addr p1, v0

    long-to-int p2, p1

    .line 212
    invoke-interface {v2, p2}, Llibcore/io/BlockGuardOsWrapper$IOEventListener;->onWriteToDisk(I)V

    :cond_0
    return-void
.end method

.method public mkfifo(Ljava/lang/String;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 218
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 219
    invoke-super {p0, p1, p2}, Llibcore/io/BlockGuardOs;->mkfifo(Ljava/lang/String;I)V

    .line 220
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    .line 221
    iget-object v2, p0, Llibcore/io/BlockGuardOsWrapper;->mIOEventListener:Llibcore/io/BlockGuardOsWrapper$IOEventListener;

    if-eqz v2, :cond_0

    sub-long/2addr p1, v0

    long-to-int p2, p1

    .line 222
    invoke-interface {v2, p2}, Llibcore/io/BlockGuardOsWrapper$IOEventListener;->onWriteToDisk(I)V

    :cond_0
    return-void
.end method

.method public open(Ljava/lang/String;II)Ljava/io/FileDescriptor;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 228
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 229
    invoke-super {p0, p1, p2, p3}, Llibcore/io/BlockGuardOs;->open(Ljava/lang/String;II)Ljava/io/FileDescriptor;

    move-result-object p1

    .line 230
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    .line 231
    iget-object v2, p0, Llibcore/io/BlockGuardOsWrapper;->mIOEventListener:Llibcore/io/BlockGuardOsWrapper$IOEventListener;

    if-eqz v2, :cond_0

    sub-long/2addr p2, v0

    long-to-int p3, p2

    .line 232
    invoke-interface {v2, p3}, Llibcore/io/BlockGuardOsWrapper$IOEventListener;->onReadFromDisk(I)V

    :cond_0
    return-object p1
.end method

.method public posix_fallocate(Ljava/io/FileDescriptor;JJ)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 242
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 243
    invoke-super/range {p0 .. p5}, Llibcore/io/BlockGuardOs;->posix_fallocate(Ljava/io/FileDescriptor;JJ)V

    .line 244
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    .line 245
    iget-object p3, p0, Llibcore/io/BlockGuardOsWrapper;->mIOEventListener:Llibcore/io/BlockGuardOsWrapper$IOEventListener;

    if-eqz p3, :cond_0

    sub-long/2addr p1, v0

    long-to-int p2, p1

    .line 246
    invoke-interface {p3, p2}, Llibcore/io/BlockGuardOsWrapper$IOEventListener;->onWriteToDisk(I)V

    :cond_0
    return-void
.end method

.method public pread(Ljava/io/FileDescriptor;Ljava/nio/ByteBuffer;J)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;,
            Ljava/io/InterruptedIOException;
        }
    .end annotation

    .line 252
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 253
    invoke-super {p0, p1, p2, p3, p4}, Llibcore/io/BlockGuardOs;->pread(Ljava/io/FileDescriptor;Ljava/nio/ByteBuffer;J)I

    move-result p1

    .line 254
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    .line 255
    iget-object p4, p0, Llibcore/io/BlockGuardOsWrapper;->mIOEventListener:Llibcore/io/BlockGuardOsWrapper$IOEventListener;

    if-eqz p4, :cond_0

    sub-long/2addr p2, v0

    long-to-int p3, p2

    .line 256
    invoke-interface {p4, p3}, Llibcore/io/BlockGuardOsWrapper$IOEventListener;->onReadFromDisk(I)V

    :cond_0
    return p1
.end method

.method public pread(Ljava/io/FileDescriptor;[BIIJ)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;,
            Ljava/io/InterruptedIOException;
        }
    .end annotation

    .line 263
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 264
    invoke-super/range {p0 .. p6}, Llibcore/io/BlockGuardOs;->pread(Ljava/io/FileDescriptor;[BIIJ)I

    move-result p1

    .line 265
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    .line 266
    iget-object p4, p0, Llibcore/io/BlockGuardOsWrapper;->mIOEventListener:Llibcore/io/BlockGuardOsWrapper$IOEventListener;

    if-eqz p4, :cond_0

    sub-long/2addr p2, v0

    long-to-int p3, p2

    .line 267
    invoke-interface {p4, p3}, Llibcore/io/BlockGuardOsWrapper$IOEventListener;->onReadFromDisk(I)V

    :cond_0
    return p1
.end method

.method public pwrite(Ljava/io/FileDescriptor;Ljava/nio/ByteBuffer;J)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;,
            Ljava/io/InterruptedIOException;
        }
    .end annotation

    .line 274
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 275
    invoke-super {p0, p1, p2, p3, p4}, Llibcore/io/BlockGuardOs;->pwrite(Ljava/io/FileDescriptor;Ljava/nio/ByteBuffer;J)I

    move-result p1

    .line 276
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    .line 277
    iget-object p4, p0, Llibcore/io/BlockGuardOsWrapper;->mIOEventListener:Llibcore/io/BlockGuardOsWrapper$IOEventListener;

    if-eqz p4, :cond_0

    sub-long/2addr p2, v0

    long-to-int p3, p2

    .line 278
    invoke-interface {p4, p3}, Llibcore/io/BlockGuardOsWrapper$IOEventListener;->onWriteToDisk(I)V

    :cond_0
    return p1
.end method

.method public pwrite(Ljava/io/FileDescriptor;[BIIJ)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;,
            Ljava/io/InterruptedIOException;
        }
    .end annotation

    .line 285
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 286
    invoke-super/range {p0 .. p6}, Llibcore/io/BlockGuardOs;->pwrite(Ljava/io/FileDescriptor;[BIIJ)I

    move-result p1

    .line 287
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    .line 288
    iget-object p4, p0, Llibcore/io/BlockGuardOsWrapper;->mIOEventListener:Llibcore/io/BlockGuardOsWrapper$IOEventListener;

    if-eqz p4, :cond_0

    sub-long/2addr p2, v0

    long-to-int p3, p2

    .line 289
    invoke-interface {p4, p3}, Llibcore/io/BlockGuardOsWrapper$IOEventListener;->onWriteToDisk(I)V

    :cond_0
    return p1
.end method

.method public read(Ljava/io/FileDescriptor;Ljava/nio/ByteBuffer;)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;,
            Ljava/io/InterruptedIOException;
        }
    .end annotation

    .line 296
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 297
    invoke-super {p0, p1, p2}, Llibcore/io/BlockGuardOs;->read(Ljava/io/FileDescriptor;Ljava/nio/ByteBuffer;)I

    move-result p1

    .line 298
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 299
    iget-object p2, p0, Llibcore/io/BlockGuardOsWrapper;->mIOEventListener:Llibcore/io/BlockGuardOsWrapper$IOEventListener;

    if-eqz p2, :cond_0

    sub-long/2addr v2, v0

    long-to-int v0, v2

    .line 300
    invoke-interface {p2, v0}, Llibcore/io/BlockGuardOsWrapper$IOEventListener;->onReadFromDisk(I)V

    :cond_0
    return p1
.end method

.method public read(Ljava/io/FileDescriptor;[BII)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;,
            Ljava/io/InterruptedIOException;
        }
    .end annotation

    .line 307
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 308
    invoke-super {p0, p1, p2, p3, p4}, Llibcore/io/BlockGuardOs;->read(Ljava/io/FileDescriptor;[BII)I

    move-result p1

    .line 309
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    .line 310
    iget-object p4, p0, Llibcore/io/BlockGuardOsWrapper;->mIOEventListener:Llibcore/io/BlockGuardOsWrapper$IOEventListener;

    if-eqz p4, :cond_0

    sub-long/2addr p2, v0

    long-to-int p3, p2

    .line 311
    invoke-interface {p4, p3}, Llibcore/io/BlockGuardOsWrapper$IOEventListener;->onReadFromDisk(I)V

    :cond_0
    return p1
.end method

.method public readlink(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 318
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 319
    invoke-super {p0, p1}, Llibcore/io/BlockGuardOs;->readlink(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 320
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 321
    iget-object v4, p0, Llibcore/io/BlockGuardOsWrapper;->mIOEventListener:Llibcore/io/BlockGuardOsWrapper$IOEventListener;

    if-eqz v4, :cond_0

    sub-long/2addr v2, v0

    long-to-int v0, v2

    .line 322
    invoke-interface {v4, v0}, Llibcore/io/BlockGuardOsWrapper$IOEventListener;->onReadFromDisk(I)V

    :cond_0
    return-object p1
.end method

.method public readv(Ljava/io/FileDescriptor;[Ljava/lang/Object;[I[I)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;,
            Ljava/io/InterruptedIOException;
        }
    .end annotation

    .line 340
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 341
    invoke-super {p0, p1, p2, p3, p4}, Llibcore/io/BlockGuardOs;->readv(Ljava/io/FileDescriptor;[Ljava/lang/Object;[I[I)I

    move-result p1

    .line 342
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    .line 343
    iget-object p4, p0, Llibcore/io/BlockGuardOsWrapper;->mIOEventListener:Llibcore/io/BlockGuardOsWrapper$IOEventListener;

    if-eqz p4, :cond_0

    sub-long/2addr p2, v0

    long-to-int p3, p2

    .line 344
    invoke-interface {p4, p3}, Llibcore/io/BlockGuardOsWrapper$IOEventListener;->onReadFromDisk(I)V

    :cond_0
    return p1
.end method

.method public realpath(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 329
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 330
    invoke-super {p0, p1}, Llibcore/io/BlockGuardOs;->realpath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 331
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 332
    iget-object v4, p0, Llibcore/io/BlockGuardOsWrapper;->mIOEventListener:Llibcore/io/BlockGuardOsWrapper$IOEventListener;

    if-eqz v4, :cond_0

    sub-long/2addr v2, v0

    long-to-int v0, v2

    .line 333
    invoke-interface {v4, v0}, Llibcore/io/BlockGuardOsWrapper$IOEventListener;->onReadFromDisk(I)V

    :cond_0
    return-object p1
.end method

.method public remove(Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 351
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 352
    invoke-super {p0, p1}, Llibcore/io/BlockGuardOs;->remove(Ljava/lang/String;)V

    .line 353
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 354
    iget-object p1, p0, Llibcore/io/BlockGuardOsWrapper;->mIOEventListener:Llibcore/io/BlockGuardOsWrapper$IOEventListener;

    if-eqz p1, :cond_0

    sub-long/2addr v2, v0

    long-to-int v0, v2

    .line 355
    invoke-interface {p1, v0}, Llibcore/io/BlockGuardOsWrapper$IOEventListener;->onWriteToDisk(I)V

    :cond_0
    return-void
.end method

.method public rename(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 361
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 362
    invoke-super {p0, p1, p2}, Llibcore/io/BlockGuardOs;->rename(Ljava/lang/String;Ljava/lang/String;)V

    .line 363
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    .line 364
    iget-object v2, p0, Llibcore/io/BlockGuardOsWrapper;->mIOEventListener:Llibcore/io/BlockGuardOsWrapper$IOEventListener;

    if-eqz v2, :cond_0

    sub-long/2addr p1, v0

    long-to-int p2, p1

    .line 365
    invoke-interface {v2, p2}, Llibcore/io/BlockGuardOsWrapper$IOEventListener;->onWriteToDisk(I)V

    :cond_0
    return-void
.end method

.method public sendfile(Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Landroid/util/MutableLong;J)J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 371
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 372
    invoke-super/range {p0 .. p5}, Llibcore/io/BlockGuardOs;->sendfile(Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Landroid/util/MutableLong;J)J

    move-result-wide p1

    .line 373
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p3

    .line 374
    iget-object p5, p0, Llibcore/io/BlockGuardOsWrapper;->mIOEventListener:Llibcore/io/BlockGuardOsWrapper$IOEventListener;

    if-eqz p5, :cond_0

    sub-long/2addr p3, v0

    long-to-int p4, p3

    .line 375
    invoke-interface {p5, p4}, Llibcore/io/BlockGuardOsWrapper$IOEventListener;->onWriteToDisk(I)V

    :cond_0
    return-wide p1
.end method

.method public setFDNewListener(Llibcore/io/BlockGuardOsWrapper$FDNewListener;)V
    .locals 0

    .line 45
    iput-object p1, p0, Llibcore/io/BlockGuardOsWrapper;->mFDNewListener:Llibcore/io/BlockGuardOsWrapper$FDNewListener;

    return-void
.end method

.method public setIOEventListener(Llibcore/io/BlockGuardOsWrapper$IOEventListener;)V
    .locals 0

    .line 41
    iput-object p1, p0, Llibcore/io/BlockGuardOsWrapper;->mIOEventListener:Llibcore/io/BlockGuardOsWrapper$IOEventListener;

    return-void
.end method

.method public stat(Ljava/lang/String;)Landroid/system/StructStat;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 382
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 383
    invoke-super {p0, p1}, Llibcore/io/BlockGuardOs;->stat(Ljava/lang/String;)Landroid/system/StructStat;

    move-result-object p1

    .line 384
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 385
    iget-object v4, p0, Llibcore/io/BlockGuardOsWrapper;->mIOEventListener:Llibcore/io/BlockGuardOsWrapper$IOEventListener;

    if-eqz v4, :cond_0

    sub-long/2addr v2, v0

    long-to-int v0, v2

    .line 386
    invoke-interface {v4, v0}, Llibcore/io/BlockGuardOsWrapper$IOEventListener;->onReadFromDisk(I)V

    :cond_0
    return-object p1
.end method

.method public statvfs(Ljava/lang/String;)Landroid/system/StructStatVfs;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 393
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 394
    invoke-super {p0, p1}, Llibcore/io/BlockGuardOs;->statvfs(Ljava/lang/String;)Landroid/system/StructStatVfs;

    move-result-object p1

    .line 395
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 396
    iget-object v4, p0, Llibcore/io/BlockGuardOsWrapper;->mIOEventListener:Llibcore/io/BlockGuardOsWrapper$IOEventListener;

    if-eqz v4, :cond_0

    sub-long/2addr v2, v0

    long-to-int v0, v2

    .line 397
    invoke-interface {v4, v0}, Llibcore/io/BlockGuardOsWrapper$IOEventListener;->onReadFromDisk(I)V

    :cond_0
    return-object p1
.end method

.method public symlink(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;
        }
    .end annotation

    .line 404
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 405
    invoke-super {p0, p1, p2}, Llibcore/io/BlockGuardOs;->symlink(Ljava/lang/String;Ljava/lang/String;)V

    .line 406
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    .line 407
    iget-object v2, p0, Llibcore/io/BlockGuardOsWrapper;->mIOEventListener:Llibcore/io/BlockGuardOsWrapper$IOEventListener;

    if-eqz v2, :cond_0

    sub-long/2addr p1, v0

    long-to-int p2, p1

    .line 408
    invoke-interface {v2, p2}, Llibcore/io/BlockGuardOsWrapper$IOEventListener;->onReadFromDisk(I)V

    :cond_0
    return-void
.end method

.method public write(Ljava/io/FileDescriptor;Ljava/nio/ByteBuffer;)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;,
            Ljava/io/InterruptedIOException;
        }
    .end annotation

    .line 414
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 415
    invoke-super {p0, p1, p2}, Llibcore/io/BlockGuardOs;->write(Ljava/io/FileDescriptor;Ljava/nio/ByteBuffer;)I

    move-result p1

    .line 416
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 417
    iget-object p2, p0, Llibcore/io/BlockGuardOsWrapper;->mIOEventListener:Llibcore/io/BlockGuardOsWrapper$IOEventListener;

    if-eqz p2, :cond_0

    sub-long/2addr v2, v0

    long-to-int v0, v2

    .line 418
    invoke-interface {p2, v0}, Llibcore/io/BlockGuardOsWrapper$IOEventListener;->onWriteToDisk(I)V

    :cond_0
    return p1
.end method

.method public write(Ljava/io/FileDescriptor;[BII)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;,
            Ljava/io/InterruptedIOException;
        }
    .end annotation

    .line 425
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 426
    invoke-super {p0, p1, p2, p3, p4}, Llibcore/io/BlockGuardOs;->write(Ljava/io/FileDescriptor;[BII)I

    move-result p1

    .line 427
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    .line 428
    iget-object p4, p0, Llibcore/io/BlockGuardOsWrapper;->mIOEventListener:Llibcore/io/BlockGuardOsWrapper$IOEventListener;

    if-eqz p4, :cond_0

    sub-long/2addr p2, v0

    long-to-int p3, p2

    .line 429
    invoke-interface {p4, p3}, Llibcore/io/BlockGuardOsWrapper$IOEventListener;->onWriteToDisk(I)V

    :cond_0
    return p1
.end method

.method public writev(Ljava/io/FileDescriptor;[Ljava/lang/Object;[I[I)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;,
            Ljava/io/InterruptedIOException;
        }
    .end annotation

    .line 436
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 437
    invoke-super {p0, p1, p2, p3, p4}, Llibcore/io/BlockGuardOs;->writev(Ljava/io/FileDescriptor;[Ljava/lang/Object;[I[I)I

    move-result p1

    .line 438
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    .line 439
    iget-object p4, p0, Llibcore/io/BlockGuardOsWrapper;->mIOEventListener:Llibcore/io/BlockGuardOsWrapper$IOEventListener;

    if-eqz p4, :cond_0

    sub-long/2addr p2, v0

    long-to-int p3, p2

    .line 440
    invoke-interface {p4, p3}, Llibcore/io/BlockGuardOsWrapper$IOEventListener;->onWriteToDisk(I)V

    :cond_0
    return p1
.end method

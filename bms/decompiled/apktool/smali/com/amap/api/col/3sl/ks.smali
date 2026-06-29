.class public final Lcom/amap/api/col/3sl/ks;
.super Ljava/lang/Object;
.source "DiskLruCache.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3sl/ks$c;,
        Lcom/amap/api/col/3sl/ks$a;,
        Lcom/amap/api/col/3sl/ks$b;
    }
.end annotation


# static fields
.field static final a:Ljava/util/regex/Pattern;

.field public static final b:Ljava/nio/charset/Charset;

.field static final c:Ljava/nio/charset/Charset;

.field static d:Ljava/util/concurrent/ThreadPoolExecutor;

.field private static final r:Ljava/util/concurrent/ThreadFactory;

.field private static final t:Ljava/io/OutputStream;


# instance fields
.field private final e:Ljava/io/File;

.field private final f:Ljava/io/File;

.field private final g:Ljava/io/File;

.field private final h:Ljava/io/File;

.field private final i:I

.field private j:J

.field private final k:I

.field private l:J

.field private m:Ljava/io/Writer;

.field private n:I

.field private final o:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lcom/amap/api/col/3sl/ks$c;",
            ">;"
        }
    .end annotation
.end field

.field private p:I

.field private q:J

.field private final s:Ljava/util/concurrent/Callable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Callable<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 9

    const-string v0, "[a-z0-9_-]{1,120}"

    .line 108
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/amap/api/col/3sl/ks;->a:Ljava/util/regex/Pattern;

    const-string v0, "US-ASCII"

    .line 115
    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Lcom/amap/api/col/3sl/ks;->b:Ljava/nio/charset/Charset;

    const-string v0, "UTF-8"

    .line 116
    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    sput-object v0, Lcom/amap/api/col/3sl/ks;->c:Ljava/nio/charset/Charset;

    .line 176
    new-instance v8, Lcom/amap/api/col/3sl/ks$1;

    invoke-direct {v8}, Lcom/amap/api/col/3sl/ks$1;-><init>()V

    sput-object v8, Lcom/amap/api/col/3sl/ks;->r:Ljava/util/concurrent/ThreadFactory;

    .line 186
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const-wide/16 v4, 0x3c

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v7}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    sput-object v0, Lcom/amap/api/col/3sl/ks;->d:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 795
    new-instance v0, Lcom/amap/api/col/3sl/ks$3;

    invoke-direct {v0}, Lcom/amap/api/col/3sl/ks$3;-><init>()V

    sput-object v0, Lcom/amap/api/col/3sl/ks;->t:Ljava/io/OutputStream;

    return-void
.end method

.method private constructor <init>(Ljava/io/File;J)V
    .locals 6

    .line 224
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/amap/api/col/3sl/ks;->l:J

    const/16 v2, 0x3e8

    iput v2, p0, Lcom/amap/api/col/3sl/ks;->n:I

    .line 153
    new-instance v2, Ljava/util/LinkedHashMap;

    const/4 v3, 0x0

    const/high16 v4, 0x3f400000    # 0.75f

    const/4 v5, 0x1

    invoke-direct {v2, v3, v4, v5}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    iput-object v2, p0, Lcom/amap/api/col/3sl/ks;->o:Ljava/util/LinkedHashMap;

    iput-wide v0, p0, Lcom/amap/api/col/3sl/ks;->q:J

    .line 207
    new-instance v0, Lcom/amap/api/col/3sl/ks$2;

    invoke-direct {v0, p0}, Lcom/amap/api/col/3sl/ks$2;-><init>(Lcom/amap/api/col/3sl/ks;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ks;->s:Ljava/util/concurrent/Callable;

    iput-object p1, p0, Lcom/amap/api/col/3sl/ks;->e:Ljava/io/File;

    iput v5, p0, Lcom/amap/api/col/3sl/ks;->i:I

    .line 227
    new-instance v0, Ljava/io/File;

    const-string v1, "journal"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ks;->f:Ljava/io/File;

    .line 228
    new-instance v0, Ljava/io/File;

    const-string v1, "journal.tmp"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ks;->g:Ljava/io/File;

    .line 229
    new-instance v0, Ljava/io/File;

    const-string v1, "journal.bkp"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ks;->h:Ljava/io/File;

    iput v5, p0, Lcom/amap/api/col/3sl/ks;->k:I

    iput-wide p2, p0, Lcom/amap/api/col/3sl/ks;->j:J

    return-void
.end method

.method public static a(Ljava/io/File;J)Lcom/amap/api/col/3sl/ks;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_3

    .line 253
    new-instance v0, Ljava/io/File;

    const-string v1, "journal.bkp"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 255
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 256
    new-instance v1, Ljava/io/File;

    const-string v2, "journal"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 258
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 259
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 261
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3sl/ks;->a(Ljava/io/File;Ljava/io/File;Z)V

    .line 266
    :cond_1
    :goto_0
    new-instance v0, Lcom/amap/api/col/3sl/ks;

    invoke-direct {v0, p0, p1, p2}, Lcom/amap/api/col/3sl/ks;-><init>(Ljava/io/File;J)V

    iget-object v1, v0, Lcom/amap/api/col/3sl/ks;->f:Ljava/io/File;

    .line 268
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 270
    :try_start_0
    invoke-direct {v0}, Lcom/amap/api/col/3sl/ks;->g()V

    .line 271
    invoke-direct {v0}, Lcom/amap/api/col/3sl/ks;->h()V

    .line 272
    new-instance v1, Ljava/io/BufferedWriter;

    new-instance v2, Ljava/io/OutputStreamWriter;

    new-instance v3, Ljava/io/FileOutputStream;

    iget-object v4, v0, Lcom/amap/api/col/3sl/ks;->f:Ljava/io/File;

    const/4 v5, 0x1

    invoke-direct {v3, v4, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    sget-object v4, Lcom/amap/api/col/3sl/ks;->b:Ljava/nio/charset/Charset;

    invoke-direct {v2, v3, v4}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    iput-object v1, v0, Lcom/amap/api/col/3sl/ks;->m:Ljava/io/Writer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 277
    :catchall_0
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ks;->d()V

    .line 282
    :cond_2
    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 283
    new-instance v0, Lcom/amap/api/col/3sl/ks;

    invoke-direct {v0, p0, p1, p2}, Lcom/amap/api/col/3sl/ks;-><init>(Ljava/io/File;J)V

    .line 284
    invoke-direct {v0}, Lcom/amap/api/col/3sl/ks;->i()V

    return-object v0

    .line 246
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "maxSize <= 0"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/ks;)Ljava/io/Writer;
    .locals 0

    .line 99
    iget-object p0, p0, Lcom/amap/api/col/3sl/ks;->m:Ljava/io/Writer;

    return-object p0
.end method

.method public static a()V
    .locals 1

    sget-object v0, Lcom/amap/api/col/3sl/ks;->d:Ljava/util/concurrent/ThreadPoolExecutor;

    if-eqz v0, :cond_0

    .line 190
    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->isShutdown()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/amap/api/col/3sl/ks;->d:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 191
    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdown()V

    :cond_0
    return-void
.end method

.method private declared-synchronized a(Lcom/amap/api/col/3sl/ks$a;Z)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 564
    :try_start_0
    invoke-static {p1}, Lcom/amap/api/col/3sl/ks$a;->a(Lcom/amap/api/col/3sl/ks$a;)Lcom/amap/api/col/3sl/ks$c;

    move-result-object v0

    .line 565
    invoke-static {v0}, Lcom/amap/api/col/3sl/ks$c;->b(Lcom/amap/api/col/3sl/ks$c;)Lcom/amap/api/col/3sl/ks$a;

    move-result-object v1

    if-ne v1, p1, :cond_a

    const/4 v1, 0x0

    if-eqz p2, :cond_2

    .line 571
    invoke-static {v0}, Lcom/amap/api/col/3sl/ks$c;->e(Lcom/amap/api/col/3sl/ks$c;)Z

    move-result v2

    if-nez v2, :cond_2

    const/4 v2, 0x0

    :goto_0
    iget v3, p0, Lcom/amap/api/col/3sl/ks;->k:I

    if-ge v2, v3, :cond_2

    .line 573
    invoke-static {p1}, Lcom/amap/api/col/3sl/ks$a;->b(Lcom/amap/api/col/3sl/ks$a;)[Z

    move-result-object v3

    aget-boolean v3, v3, v2

    if-eqz v3, :cond_1

    .line 579
    invoke-virtual {v0, v2}, Lcom/amap/api/col/3sl/ks$c;->b(I)Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_0

    .line 580
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/ks$a;->c()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 581
    monitor-exit p0

    return-void

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 574
    :cond_1
    :try_start_1
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/ks$a;->c()V

    .line 575
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Newly created entry didn\'t create value for index "

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    :goto_1
    iget p1, p0, Lcom/amap/api/col/3sl/ks;->k:I

    if-ge v1, p1, :cond_5

    .line 587
    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/ks$c;->b(I)Ljava/io/File;

    move-result-object p1

    if-eqz p2, :cond_3

    .line 589
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 590
    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/ks$c;->a(I)Ljava/io/File;

    move-result-object v2

    .line 591
    invoke-virtual {p1, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 595
    invoke-static {v0}, Lcom/amap/api/col/3sl/ks$c;->c(Lcom/amap/api/col/3sl/ks$c;)[J

    move-result-object p1

    aget-wide v3, p1, v1

    .line 596
    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v5

    .line 597
    invoke-static {v0}, Lcom/amap/api/col/3sl/ks$c;->c(Lcom/amap/api/col/3sl/ks$c;)[J

    move-result-object p1

    aput-wide v5, p1, v1

    iget-wide v7, p0, Lcom/amap/api/col/3sl/ks;->l:J

    sub-long/2addr v7, v3

    add-long/2addr v7, v5

    iput-wide v7, p0, Lcom/amap/api/col/3sl/ks;->l:J

    goto :goto_2

    .line 601
    :cond_3
    invoke-static {p1}, Lcom/amap/api/col/3sl/ks;->a(Ljava/io/File;)V

    :cond_4
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_5
    iget p1, p0, Lcom/amap/api/col/3sl/ks;->p:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/amap/api/col/3sl/ks;->p:I

    const/4 p1, 0x0

    .line 606
    invoke-static {v0, p1}, Lcom/amap/api/col/3sl/ks$c;->a(Lcom/amap/api/col/3sl/ks$c;Lcom/amap/api/col/3sl/ks$a;)Lcom/amap/api/col/3sl/ks$a;

    .line 607
    invoke-static {v0}, Lcom/amap/api/col/3sl/ks$c;->e(Lcom/amap/api/col/3sl/ks$c;)Z

    move-result p1

    or-int/2addr p1, p2

    const/16 v1, 0xa

    if-eqz p1, :cond_6

    .line 608
    invoke-static {v0}, Lcom/amap/api/col/3sl/ks$c;->a(Lcom/amap/api/col/3sl/ks$c;)Z

    iget-object p1, p0, Lcom/amap/api/col/3sl/ks;->m:Ljava/io/Writer;

    .line 609
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "CLEAN "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/amap/api/col/3sl/ks$c;->d(Lcom/amap/api/col/3sl/ks$c;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ks$c;->a()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    if-eqz p2, :cond_7

    iget-wide p1, p0, Lcom/amap/api/col/3sl/ks;->q:J

    const-wide/16 v1, 0x1

    add-long/2addr v1, p1

    iput-wide v1, p0, Lcom/amap/api/col/3sl/ks;->q:J

    .line 612
    invoke-static {v0, p1, p2}, Lcom/amap/api/col/3sl/ks$c;->a(Lcom/amap/api/col/3sl/ks$c;J)J

    goto :goto_3

    :cond_6
    iget-object p1, p0, Lcom/amap/api/col/3sl/ks;->o:Ljava/util/LinkedHashMap;

    .line 615
    invoke-static {v0}, Lcom/amap/api/col/3sl/ks$c;->d(Lcom/amap/api/col/3sl/ks$c;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/amap/api/col/3sl/ks;->m:Ljava/io/Writer;

    .line 616
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v2, "REMOVE "

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/amap/api/col/3sl/ks$c;->d(Lcom/amap/api/col/3sl/ks$c;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    :cond_7
    :goto_3
    iget-object p1, p0, Lcom/amap/api/col/3sl/ks;->m:Ljava/io/Writer;

    .line 618
    invoke-virtual {p1}, Ljava/io/Writer;->flush()V

    iget-wide p1, p0, Lcom/amap/api/col/3sl/ks;->l:J

    iget-wide v0, p0, Lcom/amap/api/col/3sl/ks;->j:J

    cmp-long v2, p1, v0

    if-gtz v2, :cond_8

    .line 620
    invoke-direct {p0}, Lcom/amap/api/col/3sl/ks;->j()Z

    move-result p1

    if-eqz p1, :cond_9

    .line 621
    :cond_8
    invoke-static {}, Lcom/amap/api/col/3sl/ks;->f()Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object p1

    iget-object p2, p0, Lcom/amap/api/col/3sl/ks;->s:Ljava/util/concurrent/Callable;

    invoke-virtual {p1, p2}, Ljava/util/concurrent/ThreadPoolExecutor;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 623
    :cond_9
    monitor-exit p0

    return-void

    .line 566
    :cond_a
    :try_start_2
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception p1

    monitor-exit p0

    goto :goto_5

    :goto_4
    throw p1

    :goto_5
    goto :goto_4
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/ks;Lcom/amap/api/col/3sl/ks$a;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 99
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3sl/ks;->a(Lcom/amap/api/col/3sl/ks$a;Z)V

    return-void
.end method

.method public static a(Ljava/io/Closeable;)V
    .locals 0

    if-eqz p0, :cond_0

    .line 1014
    :try_start_0
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    return-void

    :catch_0
    move-exception p0

    .line 1016
    throw p0

    :catch_1
    :cond_0
    return-void
.end method

.method private static a(Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 433
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    .line 434
    :cond_0
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0}, Ljava/io/IOException;-><init>()V

    throw p0

    :cond_1
    :goto_0
    return-void
.end method

.method private static a(Ljava/io/File;Ljava/io/File;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p2, :cond_0

    .line 441
    invoke-static {p1}, Lcom/amap/api/col/3sl/ks;->a(Ljava/io/File;)V

    .line 443
    :cond_0
    invoke-virtual {p0, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_1

    return-void

    .line 444
    :cond_1
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0}, Ljava/io/IOException;-><init>()V

    throw p0
.end method

.method static synthetic b(Lcom/amap/api/col/3sl/ks;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 99
    invoke-direct {p0}, Lcom/amap/api/col/3sl/ks;->l()V

    return-void
.end method

.method private static b(Ljava/io/File;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 997
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 1001
    array-length p0, v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p0, :cond_2

    aget-object v2, v0, v1

    .line 1002
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 1003
    invoke-static {v2}, Lcom/amap/api/col/3sl/ks;->b(Ljava/io/File;)V

    .line 1005
    :cond_0
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    move-result v3

    if-eqz v3, :cond_1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1006
    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string v0, "failed to delete file: "

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    return-void

    .line 999
    :cond_3
    new-instance v0, Ljava/io/IOException;

    const-string v1, "not a readable directory: "

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method

.method static synthetic c(Lcom/amap/api/col/3sl/ks;)Z
    .locals 0

    .line 99
    invoke-direct {p0}, Lcom/amap/api/col/3sl/ks;->j()Z

    move-result p0

    return p0
.end method

.method private declared-synchronized d(Ljava/lang/String;)Lcom/amap/api/col/3sl/ks$a;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 504
    :try_start_0
    invoke-direct {p0}, Lcom/amap/api/col/3sl/ks;->k()V

    .line 505
    invoke-static {p1}, Lcom/amap/api/col/3sl/ks;->e(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/ks;->o:Ljava/util/LinkedHashMap;

    .line 506
    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/col/3sl/ks$c;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 513
    new-instance v0, Lcom/amap/api/col/3sl/ks$c;

    invoke-direct {v0, p0, p1, v1}, Lcom/amap/api/col/3sl/ks$c;-><init>(Lcom/amap/api/col/3sl/ks;Ljava/lang/String;B)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/ks;->o:Ljava/util/LinkedHashMap;

    .line 514
    invoke-virtual {v2, p1, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 515
    :cond_0
    invoke-static {v0}, Lcom/amap/api/col/3sl/ks$c;->b(Lcom/amap/api/col/3sl/ks$c;)Lcom/amap/api/col/3sl/ks$a;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_1

    .line 517
    monitor-exit p0

    const/4 p1, 0x0

    return-object p1

    .line 520
    :cond_1
    :goto_0
    :try_start_1
    new-instance v2, Lcom/amap/api/col/3sl/ks$a;

    invoke-direct {v2, p0, v0, v1}, Lcom/amap/api/col/3sl/ks$a;-><init>(Lcom/amap/api/col/3sl/ks;Lcom/amap/api/col/3sl/ks$c;B)V

    .line 521
    invoke-static {v0, v2}, Lcom/amap/api/col/3sl/ks$c;->a(Lcom/amap/api/col/3sl/ks$c;Lcom/amap/api/col/3sl/ks$a;)Lcom/amap/api/col/3sl/ks$a;

    iget-object v0, p0, Lcom/amap/api/col/3sl/ks;->m:Ljava/io/Writer;

    .line 524
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "DIRTY "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0xa

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/ks;->m:Ljava/io/Writer;

    .line 525
    invoke-virtual {p1}, Ljava/io/Writer;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 526
    monitor-exit p0

    return-object v2

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method static synthetic d(Lcom/amap/api/col/3sl/ks;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 99
    invoke-direct {p0}, Lcom/amap/api/col/3sl/ks;->i()V

    return-void
.end method

.method static synthetic e(Lcom/amap/api/col/3sl/ks;)I
    .locals 1

    const/4 v0, 0x0

    .line 99
    iput v0, p0, Lcom/amap/api/col/3sl/ks;->p:I

    return v0
.end method

.method static synthetic e()Ljava/io/OutputStream;
    .locals 1

    sget-object v0, Lcom/amap/api/col/3sl/ks;->t:Ljava/io/OutputStream;

    return-object v0
.end method

.method private static e(Ljava/lang/String;)V
    .locals 3

    sget-object v0, Lcom/amap/api/col/3sl/ks;->a:Ljava/util/regex/Pattern;

    .line 729
    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 730
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 731
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "keys must match regex [a-z0-9_-]{1,120}: \""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\""

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static synthetic f(Lcom/amap/api/col/3sl/ks;)I
    .locals 0

    .line 99
    iget p0, p0, Lcom/amap/api/col/3sl/ks;->k:I

    return p0
.end method

.method private static f()Ljava/util/concurrent/ThreadPoolExecutor;
    .locals 9

    :try_start_0
    sget-object v0, Lcom/amap/api/col/3sl/ks;->d:Ljava/util/concurrent/ThreadPoolExecutor;

    if-eqz v0, :cond_0

    .line 197
    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->isShutdown()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 198
    :cond_0
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    const/4 v2, 0x0

    const/4 v3, 0x1

    const-wide/16 v4, 0x3c

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/LinkedBlockingQueue;

    const/16 v1, 0x100

    invoke-direct {v7, v1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    sget-object v8, Lcom/amap/api/col/3sl/ks;->r:Ljava/util/concurrent/ThreadFactory;

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    sput-object v0, Lcom/amap/api/col/3sl/ks;->d:Ljava/util/concurrent/ThreadPoolExecutor;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 202
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    :goto_0
    sget-object v0, Lcom/amap/api/col/3sl/ks;->d:Ljava/util/concurrent/ThreadPoolExecutor;

    return-object v0
.end method

.method static synthetic g(Lcom/amap/api/col/3sl/ks;)Ljava/io/File;
    .locals 0

    .line 99
    iget-object p0, p0, Lcom/amap/api/col/3sl/ks;->e:Ljava/io/File;

    return-object p0
.end method

.method private g()V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, ", "

    .line 289
    new-instance v1, Lcom/amap/api/col/3sl/kt;

    new-instance v2, Ljava/io/FileInputStream;

    iget-object v3, p0, Lcom/amap/api/col/3sl/ks;->f:Ljava/io/File;

    invoke-direct {v2, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    sget-object v3, Lcom/amap/api/col/3sl/ks;->b:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v3}, Lcom/amap/api/col/3sl/kt;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    .line 292
    :try_start_0
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/kt;->a()Ljava/lang/String;

    move-result-object v2

    .line 293
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/kt;->a()Ljava/lang/String;

    move-result-object v3

    .line 294
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/kt;->a()Ljava/lang/String;

    move-result-object v4

    .line 295
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/kt;->a()Ljava/lang/String;

    move-result-object v5

    .line 296
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/kt;->a()Ljava/lang/String;

    move-result-object v6

    const-string v7, "libcore.io.DiskLruCache"

    .line 297
    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_7

    const-string v7, "1"

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_7

    iget v7, p0, Lcom/amap/api/col/3sl/ks;->i:I

    .line 298
    invoke-static {v7}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    iget v4, p0, Lcom/amap/api/col/3sl/ks;->k:I

    .line 299
    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    const-string v4, ""

    .line 300
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v4, :cond_7

    const/4 v0, 0x0

    const/4 v2, 0x0

    .line 309
    :goto_0
    :try_start_1
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/kt;->a()Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x20

    .line 1322
    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v5
    :try_end_1
    .catch Ljava/io/EOFException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v6, "unexpected journal line: "

    const/4 v7, -0x1

    if-eq v5, v7, :cond_6

    add-int/lit8 v8, v5, 0x1

    .line 1328
    :try_start_2
    invoke-virtual {v3, v4, v8}, Ljava/lang/String;->indexOf(II)I

    move-result v4

    if-ne v4, v7, :cond_0

    .line 1331
    invoke-virtual {v3, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x6

    if-ne v5, v9, :cond_1

    const-string v9, "REMOVE"

    .line 1332
    invoke-virtual {v3, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1

    iget-object v3, p0, Lcom/amap/api/col/3sl/ks;->o:Ljava/util/LinkedHashMap;

    .line 1333
    invoke-virtual {v3, v8}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 1337
    :cond_0
    invoke-virtual {v3, v8, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    :cond_1
    iget-object v9, p0, Lcom/amap/api/col/3sl/ks;->o:Ljava/util/LinkedHashMap;

    .line 1340
    invoke-virtual {v9, v8}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/amap/api/col/3sl/ks$c;

    if-nez v9, :cond_2

    .line 1342
    new-instance v9, Lcom/amap/api/col/3sl/ks$c;

    invoke-direct {v9, p0, v8, v0}, Lcom/amap/api/col/3sl/ks$c;-><init>(Lcom/amap/api/col/3sl/ks;Ljava/lang/String;B)V

    iget-object v10, p0, Lcom/amap/api/col/3sl/ks;->o:Ljava/util/LinkedHashMap;

    .line 1343
    invoke-virtual {v10, v8, v9}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    const/4 v8, 0x5

    if-eq v4, v7, :cond_3

    if-ne v5, v8, :cond_3

    const-string v10, "CLEAN"

    .line 1347
    invoke-virtual {v3, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_3

    add-int/lit8 v4, v4, 0x1

    .line 1348
    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 1349
    invoke-static {v9}, Lcom/amap/api/col/3sl/ks$c;->a(Lcom/amap/api/col/3sl/ks$c;)Z

    const/4 v4, 0x0

    .line 1350
    invoke-static {v9, v4}, Lcom/amap/api/col/3sl/ks$c;->a(Lcom/amap/api/col/3sl/ks$c;Lcom/amap/api/col/3sl/ks$a;)Lcom/amap/api/col/3sl/ks$a;

    .line 1351
    invoke-static {v9, v3}, Lcom/amap/api/col/3sl/ks$c;->a(Lcom/amap/api/col/3sl/ks$c;[Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    if-ne v4, v7, :cond_4

    if-ne v5, v8, :cond_4

    const-string v8, "DIRTY"

    .line 1353
    invoke-virtual {v3, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 1354
    new-instance v3, Lcom/amap/api/col/3sl/ks$a;

    invoke-direct {v3, p0, v9, v0}, Lcom/amap/api/col/3sl/ks$a;-><init>(Lcom/amap/api/col/3sl/ks;Lcom/amap/api/col/3sl/ks$c;B)V

    invoke-static {v9, v3}, Lcom/amap/api/col/3sl/ks$c;->a(Lcom/amap/api/col/3sl/ks$c;Lcom/amap/api/col/3sl/ks$a;)Lcom/amap/api/col/3sl/ks$a;

    goto :goto_1

    :cond_4
    if-ne v4, v7, :cond_5

    const/4 v4, 0x4

    if-ne v5, v4, :cond_5

    const-string v4, "READ"

    .line 1356
    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 1359
    :cond_5
    new-instance v0, Ljava/io/IOException;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1324
    :cond_6
    new-instance v0, Ljava/io/IOException;

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2
    .catch Ljava/io/EOFException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catch_0
    :try_start_3
    iget-object v0, p0, Lcom/amap/api/col/3sl/ks;->o:Ljava/util/LinkedHashMap;

    .line 315
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->size()I

    move-result v0

    sub-int/2addr v2, v0

    iput v2, p0, Lcom/amap/api/col/3sl/ks;->p:I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 317
    invoke-static {v1}, Lcom/amap/api/col/3sl/ks;->a(Ljava/io/Closeable;)V

    return-void

    .line 301
    :cond_7
    :try_start_4
    new-instance v4, Ljava/io/IOException;

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "unexpected journal header: ["

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :catchall_0
    move-exception v0

    .line 317
    invoke-static {v1}, Lcom/amap/api/col/3sl/ks;->a(Ljava/io/Closeable;)V

    .line 318
    goto :goto_3

    :goto_2
    throw v0

    :goto_3
    goto :goto_2
.end method

.method private h()V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/ks;->g:Ljava/io/File;

    .line 368
    invoke-static {v0}, Lcom/amap/api/col/3sl/ks;->a(Ljava/io/File;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/ks;->o:Ljava/util/LinkedHashMap;

    .line 369
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 370
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/col/3sl/ks$c;

    .line 371
    invoke-static {v1}, Lcom/amap/api/col/3sl/ks$c;->b(Lcom/amap/api/col/3sl/ks$c;)Lcom/amap/api/col/3sl/ks$a;

    move-result-object v2

    const/4 v3, 0x0

    if-nez v2, :cond_1

    :goto_1
    iget v2, p0, Lcom/amap/api/col/3sl/ks;->k:I

    if-ge v3, v2, :cond_0

    iget-wide v4, p0, Lcom/amap/api/col/3sl/ks;->l:J

    .line 373
    invoke-static {v1}, Lcom/amap/api/col/3sl/ks$c;->c(Lcom/amap/api/col/3sl/ks$c;)[J

    move-result-object v2

    aget-wide v6, v2, v3

    add-long/2addr v4, v6

    iput-wide v4, p0, Lcom/amap/api/col/3sl/ks;->l:J

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    .line 376
    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/ks$c;->a(Lcom/amap/api/col/3sl/ks$c;Lcom/amap/api/col/3sl/ks$a;)Lcom/amap/api/col/3sl/ks$a;

    :goto_2
    iget v2, p0, Lcom/amap/api/col/3sl/ks;->k:I

    if-ge v3, v2, :cond_2

    .line 378
    invoke-virtual {v1, v3}, Lcom/amap/api/col/3sl/ks$c;->a(I)Ljava/io/File;

    move-result-object v2

    invoke-static {v2}, Lcom/amap/api/col/3sl/ks;->a(Ljava/io/File;)V

    .line 379
    invoke-virtual {v1, v3}, Lcom/amap/api/col/3sl/ks$c;->b(I)Ljava/io/File;

    move-result-object v2

    invoke-static {v2}, Lcom/amap/api/col/3sl/ks;->a(Ljava/io/File;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 381
    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_3
    return-void
.end method

.method private declared-synchronized i()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/ks;->m:Ljava/io/Writer;

    if-eqz v0, :cond_0

    .line 392
    invoke-virtual {v0}, Ljava/io/Writer;->close()V

    .line 395
    :cond_0
    new-instance v0, Ljava/io/BufferedWriter;

    new-instance v1, Ljava/io/OutputStreamWriter;

    new-instance v2, Ljava/io/FileOutputStream;

    iget-object v3, p0, Lcom/amap/api/col/3sl/ks;->g:Ljava/io/File;

    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    sget-object v3, Lcom/amap/api/col/3sl/ks;->b:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v3}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    const-string v1, "libcore.io.DiskLruCache"

    .line 398
    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const-string v1, "\n"

    .line 399
    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const-string v1, "1"

    .line 400
    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const-string v1, "\n"

    .line 401
    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    iget v1, p0, Lcom/amap/api/col/3sl/ks;->i:I

    .line 402
    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const-string v1, "\n"

    .line 403
    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    iget v1, p0, Lcom/amap/api/col/3sl/ks;->k:I

    .line 404
    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const-string v1, "\n"

    .line 405
    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const-string v1, "\n"

    .line 406
    invoke-virtual {v0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/ks;->o:Ljava/util/LinkedHashMap;

    .line 408
    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/col/3sl/ks$c;

    .line 409
    invoke-static {v2}, Lcom/amap/api/col/3sl/ks$c;->b(Lcom/amap/api/col/3sl/ks$c;)Lcom/amap/api/col/3sl/ks$a;

    move-result-object v3

    const/16 v4, 0xa

    if-eqz v3, :cond_1

    .line 410
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "DIRTY "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lcom/amap/api/col/3sl/ks$c;->d(Lcom/amap/api/col/3sl/ks$c;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    goto :goto_0

    .line 412
    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "CLEAN "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lcom/amap/api/col/3sl/ks$c;->d(Lcom/amap/api/col/3sl/ks$c;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lcom/amap/api/col/3sl/ks$c;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/Writer;->write(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 417
    :cond_2
    :try_start_2
    invoke-virtual {v0}, Ljava/io/Writer;->close()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/ks;->f:Ljava/io/File;

    .line 420
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/amap/api/col/3sl/ks;->f:Ljava/io/File;

    iget-object v2, p0, Lcom/amap/api/col/3sl/ks;->h:Ljava/io/File;

    .line 421
    invoke-static {v0, v2, v1}, Lcom/amap/api/col/3sl/ks;->a(Ljava/io/File;Ljava/io/File;Z)V

    :cond_3
    iget-object v0, p0, Lcom/amap/api/col/3sl/ks;->g:Ljava/io/File;

    iget-object v2, p0, Lcom/amap/api/col/3sl/ks;->f:Ljava/io/File;

    const/4 v3, 0x0

    .line 423
    invoke-static {v0, v2, v3}, Lcom/amap/api/col/3sl/ks;->a(Ljava/io/File;Ljava/io/File;Z)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/ks;->h:Ljava/io/File;

    .line 424
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 428
    new-instance v0, Ljava/io/BufferedWriter;

    new-instance v2, Ljava/io/OutputStreamWriter;

    new-instance v3, Ljava/io/FileOutputStream;

    iget-object v4, p0, Lcom/amap/api/col/3sl/ks;->f:Ljava/io/File;

    invoke-direct {v3, v4, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    sget-object v1, Lcom/amap/api/col/3sl/ks;->b:Ljava/nio/charset/Charset;

    invoke-direct {v2, v3, v1}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v0, v2}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ks;->m:Ljava/io/Writer;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 430
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v1

    .line 417
    :try_start_3
    invoke-virtual {v0}, Ljava/io/Writer;->close()V

    .line 418
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v0

    monitor-exit p0

    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method

.method private j()Z
    .locals 2

    iget v0, p0, Lcom/amap/api/col/3sl/ks;->p:I

    const/16 v1, 0x7d0

    if-lt v0, v1, :cond_0

    iget-object v1, p0, Lcom/amap/api/col/3sl/ks;->o:Ljava/util/LinkedHashMap;

    .line 632
    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private k()V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/ks;->m:Ljava/io/Writer;

    if-eqz v0, :cond_0

    return-void

    .line 678
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "cache is closed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private l()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    iget-wide v0, p0, Lcom/amap/api/col/3sl/ks;->l:J

    iget-wide v2, p0, Lcom/amap/api/col/3sl/ks;->j:J

    cmp-long v4, v0, v2

    if-gtz v4, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ks;->o:Ljava/util/LinkedHashMap;

    .line 710
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->size()I

    move-result v0

    iget v1, p0, Lcom/amap/api/col/3sl/ks;->n:I

    if-le v0, v1, :cond_0

    goto :goto_1

    :cond_0
    return-void

    :cond_1
    :goto_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/ks;->o:Ljava/util/LinkedHashMap;

    .line 711
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 712
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 713
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 714
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/ks;->c(Ljava/lang/String;)Z

    goto :goto_0
.end method


# virtual methods
.method public final declared-synchronized a(Ljava/lang/String;)Lcom/amap/api/col/3sl/ks$b;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 454
    :try_start_0
    invoke-direct {p0}, Lcom/amap/api/col/3sl/ks;->k()V

    .line 455
    invoke-static {p1}, Lcom/amap/api/col/3sl/ks;->e(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/ks;->o:Ljava/util/LinkedHashMap;

    .line 456
    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/col/3sl/ks$c;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 458
    monitor-exit p0

    return-object v1

    .line 461
    :cond_0
    :try_start_1
    invoke-static {v0}, Lcom/amap/api/col/3sl/ks$c;->e(Lcom/amap/api/col/3sl/ks$c;)Z

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v2, :cond_1

    .line 462
    monitor-exit p0

    return-object v1

    :cond_1
    :try_start_2
    iget v2, p0, Lcom/amap/api/col/3sl/ks;->k:I

    .line 468
    new-array v8, v2, [Ljava/io/InputStream;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    :try_start_3
    iget v4, p0, Lcom/amap/api/col/3sl/ks;->k:I

    if-ge v3, v4, :cond_2

    .line 471
    new-instance v4, Ljava/io/FileInputStream;

    invoke-virtual {v0, v3}, Lcom/amap/api/col/3sl/ks$c;->a(I)Ljava/io/File;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    aput-object v4, v8, v3
    :try_end_3
    .catch Ljava/io/FileNotFoundException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    :try_start_4
    iget v1, p0, Lcom/amap/api/col/3sl/ks;->p:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/amap/api/col/3sl/ks;->p:I

    iget-object v1, p0, Lcom/amap/api/col/3sl/ks;->m:Ljava/io/Writer;

    .line 486
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "READ "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/Writer;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;

    .line 487
    invoke-direct {p0}, Lcom/amap/api/col/3sl/ks;->j()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 488
    invoke-static {}, Lcom/amap/api/col/3sl/ks;->f()Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/ks;->s:Ljava/util/concurrent/Callable;

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ThreadPoolExecutor;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    .line 491
    :cond_3
    new-instance v1, Lcom/amap/api/col/3sl/ks$b;

    invoke-static {v0}, Lcom/amap/api/col/3sl/ks$c;->f(Lcom/amap/api/col/3sl/ks$c;)J

    move-result-wide v6

    invoke-static {v0}, Lcom/amap/api/col/3sl/ks$c;->c(Lcom/amap/api/col/3sl/ks$c;)[J

    move-result-object v9

    const/4 v10, 0x0

    move-object v3, v1

    move-object v4, p0

    move-object v5, p1

    invoke-direct/range {v3 .. v10}, Lcom/amap/api/col/3sl/ks$b;-><init>(Lcom/amap/api/col/3sl/ks;Ljava/lang/String;J[Ljava/io/InputStream;[JB)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    monitor-exit p0

    return-object v1

    :catch_0
    :goto_1
    :try_start_5
    iget p1, p0, Lcom/amap/api/col/3sl/ks;->k:I

    if-ge v2, p1, :cond_4

    .line 476
    aget-object p1, v8, v2

    if-eqz p1, :cond_4

    .line 477
    invoke-static {p1}, Lcom/amap/api/col/3sl/ks;->a(Ljava/io/Closeable;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 482
    :cond_4
    monitor-exit p0

    return-object v1

    :catchall_0
    move-exception p1

    monitor-exit p0

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method

.method public final a(I)V
    .locals 1

    const/16 v0, 0xa

    if-ge p1, v0, :cond_0

    const/16 p1, 0xa

    goto :goto_0

    :cond_0
    const/16 v0, 0x2710

    if-le p1, v0, :cond_1

    const/16 p1, 0x2710

    :cond_1
    :goto_0
    iput p1, p0, Lcom/amap/api/col/3sl/ks;->n:I

    return-void
.end method

.method public final b(Ljava/lang/String;)Lcom/amap/api/col/3sl/ks$a;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 499
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/ks;->d(Ljava/lang/String;)Lcom/amap/api/col/3sl/ks$a;

    move-result-object p1

    return-object p1
.end method

.method public final b()Ljava/io/File;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ks;->e:Ljava/io/File;

    return-object v0
.end method

.method public final declared-synchronized c()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 686
    :try_start_0
    invoke-direct {p0}, Lcom/amap/api/col/3sl/ks;->k()V

    .line 687
    invoke-direct {p0}, Lcom/amap/api/col/3sl/ks;->l()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/ks;->m:Ljava/io/Writer;

    .line 688
    invoke-virtual {v0}, Ljava/io/Writer;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 689
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final declared-synchronized c(Ljava/lang/String;)Z
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 642
    :try_start_0
    invoke-direct {p0}, Lcom/amap/api/col/3sl/ks;->k()V

    .line 643
    invoke-static {p1}, Lcom/amap/api/col/3sl/ks;->e(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/ks;->o:Ljava/util/LinkedHashMap;

    .line 644
    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/col/3sl/ks$c;

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    .line 645
    invoke-static {v0}, Lcom/amap/api/col/3sl/ks$c;->b(Lcom/amap/api/col/3sl/ks$c;)Lcom/amap/api/col/3sl/ks$a;

    move-result-object v2

    if-eqz v2, :cond_0

    goto :goto_2

    :cond_0
    :goto_0
    iget v2, p0, Lcom/amap/api/col/3sl/ks;->k:I

    if-ge v1, v2, :cond_3

    .line 650
    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/ks$c;->a(I)Ljava/io/File;

    move-result-object v2

    .line 651
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    .line 652
    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string v0, "failed to delete "

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    :goto_1
    iget-wide v2, p0, Lcom/amap/api/col/3sl/ks;->l:J

    .line 654
    invoke-static {v0}, Lcom/amap/api/col/3sl/ks$c;->c(Lcom/amap/api/col/3sl/ks$c;)[J

    move-result-object v4

    aget-wide v5, v4, v1

    sub-long/2addr v2, v5

    iput-wide v2, p0, Lcom/amap/api/col/3sl/ks;->l:J

    .line 655
    invoke-static {v0}, Lcom/amap/api/col/3sl/ks$c;->c(Lcom/amap/api/col/3sl/ks$c;)[J

    move-result-object v2

    const-wide/16 v3, 0x0

    aput-wide v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    iget v0, p0, Lcom/amap/api/col/3sl/ks;->p:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/amap/api/col/3sl/ks;->p:I

    iget-object v0, p0, Lcom/amap/api/col/3sl/ks;->m:Ljava/io/Writer;

    .line 659
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "REMOVE "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/Writer;->append(Ljava/lang/CharSequence;)Ljava/io/Writer;

    iget-object v0, p0, Lcom/amap/api/col/3sl/ks;->o:Ljava/util/LinkedHashMap;

    .line 660
    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 662
    invoke-direct {p0}, Lcom/amap/api/col/3sl/ks;->j()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 663
    invoke-static {}, Lcom/amap/api/col/3sl/ks;->f()Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object p1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ks;->s:Ljava/util/concurrent/Callable;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 666
    :cond_4
    monitor-exit p0

    return v1

    .line 646
    :cond_5
    :goto_2
    monitor-exit p0

    return v1

    :catchall_0
    move-exception p1

    monitor-exit p0

    goto :goto_4

    :goto_3
    throw p1

    :goto_4
    goto :goto_3
.end method

.method public final declared-synchronized close()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/ks;->m:Ljava/io/Writer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 696
    monitor-exit p0

    return-void

    .line 698
    :cond_0
    :try_start_1
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/amap/api/col/3sl/ks;->o:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/col/3sl/ks$c;

    .line 699
    invoke-static {v1}, Lcom/amap/api/col/3sl/ks$c;->b(Lcom/amap/api/col/3sl/ks$c;)Lcom/amap/api/col/3sl/ks$a;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 700
    invoke-static {v1}, Lcom/amap/api/col/3sl/ks$c;->b(Lcom/amap/api/col/3sl/ks$c;)Lcom/amap/api/col/3sl/ks$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/amap/api/col/3sl/ks$a;->c()V

    goto :goto_0

    .line 703
    :cond_2
    invoke-direct {p0}, Lcom/amap/api/col/3sl/ks;->l()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/ks;->m:Ljava/io/Writer;

    .line 704
    invoke-virtual {v0}, Ljava/io/Writer;->close()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/amap/api/col/3sl/ks;->m:Ljava/io/Writer;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 706
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method

.method public final d()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 724
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ks;->close()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/ks;->e:Ljava/io/File;

    .line 725
    invoke-static {v0}, Lcom/amap/api/col/3sl/ks;->b(Ljava/io/File;)V

    return-void
.end method

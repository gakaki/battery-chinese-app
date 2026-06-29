.class public Lcom/ali/telescope/internal/plugins/h/b;
.super Lcom/ali/telescope/base/plugin/Plugin;
.source "StartPrefPlugin.java"


# static fields
.field public static G:Z = true


# instance fields
.field private B:J

.field private H:S

.field private I:S

.field private L:J

.field private M:J

.field private P:Z

.field private Q:Z

.field private R:Z

.field private S:Z

.field private a:Lcom/ali/telescope/internal/plugins/h/a;

.field application:Landroid/app/Application;

.field private b:[Z

.field private bootActivityNameList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field e:Lcom/ali/telescope/base/plugin/ITelescopeContext;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 68
    invoke-direct {p0}, Lcom/ali/telescope/base/plugin/Plugin;-><init>()V

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/h/b;->bootActivityNameList:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 39
    iput-object v0, p0, Lcom/ali/telescope/internal/plugins/h/b;->b:[Z

    const/4 v0, 0x0

    .line 40
    iput-short v0, p0, Lcom/ali/telescope/internal/plugins/h/b;->H:S

    .line 42
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/h/b;->P:Z

    .line 44
    iput-boolean v0, p0, Lcom/ali/telescope/internal/plugins/h/b;->Q:Z

    const/4 v1, 0x1

    .line 45
    iput-boolean v1, p0, Lcom/ali/telescope/internal/plugins/h/b;->R:Z

    .line 47
    iput-boolean v1, p0, Lcom/ali/telescope/internal/plugins/h/b;->S:Z

    const-wide/16 v1, -0x1

    .line 49
    iput-wide v1, p0, Lcom/ali/telescope/internal/plugins/h/b;->L:J

    .line 50
    iput-wide v1, p0, Lcom/ali/telescope/internal/plugins/h/b;->M:J

    .line 54
    iput-short v0, p0, Lcom/ali/telescope/internal/plugins/h/b;->I:S

    return-void
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/h/b;)J
    .locals 2

    .line 36
    iget-wide v0, p0, Lcom/ali/telescope/internal/plugins/h/b;->L:J

    return-wide v0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/h/b;J)J
    .locals 0

    .line 36
    iput-wide p1, p0, Lcom/ali/telescope/internal/plugins/h/b;->M:J

    return-wide p1
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/h/b;)Lcom/ali/telescope/internal/plugins/h/a;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/ali/telescope/internal/plugins/h/b;->a:Lcom/ali/telescope/internal/plugins/h/a;

    return-object p0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/h/b;Lcom/ali/telescope/internal/plugins/h/a;)Lcom/ali/telescope/internal/plugins/h/a;
    .locals 0

    .line 36
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/h/b;->a:Lcom/ali/telescope/internal/plugins/h/a;

    return-object p1
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/h/b;)Ljava/util/ArrayList;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/ali/telescope/internal/plugins/h/b;->bootActivityNameList:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/h/b;)S
    .locals 0

    .line 36
    iget-short p0, p0, Lcom/ali/telescope/internal/plugins/h/b;->I:S

    return p0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/h/b;S)S
    .locals 0

    .line 36
    iput-short p1, p0, Lcom/ali/telescope/internal/plugins/h/b;->I:S

    return p1
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/h/b;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Lcom/ali/telescope/internal/plugins/h/b;->w()V

    return-void
.end method

.method private a(Ljava/io/File;Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x0

    .line 241
    :try_start_0
    new-instance v1, Ljava/io/BufferedWriter;

    new-instance v2, Ljava/io/FileWriter;

    invoke-direct {v2, p1}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 242
    :try_start_1
    invoke-virtual {v1, p2}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 248
    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedWriter;->flush()V

    .line 249
    invoke-virtual {v1}, Ljava/io/BufferedWriter;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_1

    :catchall_0
    move-exception p1

    move-object v0, v1

    goto :goto_2

    :catch_0
    move-exception p1

    move-object v0, v1

    goto :goto_0

    :catchall_1
    move-exception p1

    goto :goto_2

    :catch_1
    move-exception p1

    .line 244
    :goto_0
    :try_start_3
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v0, :cond_0

    .line 248
    :try_start_4
    invoke-virtual {v0}, Ljava/io/BufferedWriter;->flush()V

    .line 249
    invoke-virtual {v0}, Ljava/io/BufferedWriter;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2

    goto :goto_1

    :catch_2
    move-exception p1

    .line 252
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_0
    :goto_1
    return-void

    :goto_2
    if-eqz v0, :cond_1

    .line 248
    :try_start_5
    invoke-virtual {v0}, Ljava/io/BufferedWriter;->flush()V

    .line 249
    invoke-virtual {v0}, Ljava/io/BufferedWriter;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_3

    goto :goto_3

    :catch_3
    move-exception p2

    .line 252
    invoke-virtual {p2}, Ljava/io/IOException;->printStackTrace()V

    .line 253
    :cond_1
    :goto_3
    throw p1
.end method

.method private a(Landroid/app/Activity;)Z
    .locals 3

    .line 80
    iget-short v0, p0, Lcom/ali/telescope/internal/plugins/h/b;->H:S

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/h/b;->bootActivityNameList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    return v2

    :cond_0
    if-eqz p1, :cond_1

    .line 85
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/h/b;->bootActivityNameList:Ljava/util/ArrayList;

    iget-short v1, p0, Lcom/ali/telescope/internal/plugins/h/b;->H:S

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v2, 0x1

    .line 91
    :cond_1
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/h/b;->b:[Z

    if-eqz p1, :cond_2

    .line 92
    iget-short v0, p0, Lcom/ali/telescope/internal/plugins/h/b;->H:S

    aput-boolean v2, p1, v0

    :cond_2
    return v2
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/h/b;)Z
    .locals 0

    .line 36
    invoke-direct {p0}, Lcom/ali/telescope/internal/plugins/h/b;->c()Z

    move-result p0

    return p0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/h/b;Landroid/app/Activity;)Z
    .locals 0

    .line 36
    invoke-direct {p0, p1}, Lcom/ali/telescope/internal/plugins/h/b;->a(Landroid/app/Activity;)Z

    move-result p0

    return p0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/plugins/h/b;Z)Z
    .locals 0

    .line 36
    iput-boolean p1, p0, Lcom/ali/telescope/internal/plugins/h/b;->Q:Z

    return p1
.end method

.method static synthetic b(Lcom/ali/telescope/internal/plugins/h/b;)J
    .locals 2

    .line 36
    iget-wide v0, p0, Lcom/ali/telescope/internal/plugins/h/b;->B:J

    return-wide v0
.end method

.method static synthetic b(Lcom/ali/telescope/internal/plugins/h/b;J)J
    .locals 0

    .line 36
    iput-wide p1, p0, Lcom/ali/telescope/internal/plugins/h/b;->L:J

    return-wide p1
.end method

.method static synthetic b(Lcom/ali/telescope/internal/plugins/h/b;)S
    .locals 2

    .line 36
    iget-short v0, p0, Lcom/ali/telescope/internal/plugins/h/b;->H:S

    add-int/lit8 v1, v0, 0x1

    int-to-short v1, v1

    iput-short v1, p0, Lcom/ali/telescope/internal/plugins/h/b;->H:S

    return v0
.end method

.method static synthetic b(Lcom/ali/telescope/internal/plugins/h/b;)Z
    .locals 0

    .line 36
    iget-boolean p0, p0, Lcom/ali/telescope/internal/plugins/h/b;->P:Z

    return p0
.end method

.method static synthetic b(Lcom/ali/telescope/internal/plugins/h/b;Z)Z
    .locals 0

    .line 36
    iput-boolean p1, p0, Lcom/ali/telescope/internal/plugins/h/b;->P:Z

    return p1
.end method

.method static synthetic c(Lcom/ali/telescope/internal/plugins/h/b;)S
    .locals 2

    .line 36
    iget-short v0, p0, Lcom/ali/telescope/internal/plugins/h/b;->I:S

    add-int/lit8 v1, v0, 0x1

    int-to-short v1, v1

    iput-short v1, p0, Lcom/ali/telescope/internal/plugins/h/b;->I:S

    return v0
.end method

.method private c()Z
    .locals 5

    .line 72
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/h/b;->b:[Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 73
    :cond_0
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-boolean v4, v0, v3

    if-nez v4, :cond_1

    return v1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x1

    return v0
.end method

.method static synthetic d(Lcom/ali/telescope/internal/plugins/h/b;)S
    .locals 2

    .line 36
    iget-short v0, p0, Lcom/ali/telescope/internal/plugins/h/b;->I:S

    add-int/lit8 v1, v0, -0x1

    int-to-short v1, v1

    iput-short v1, p0, Lcom/ali/telescope/internal/plugins/h/b;->I:S

    return v0
.end method

.method private u()V
    .locals 8

    .line 200
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/h/b;->application:Landroid/app/Application;

    invoke-static {v0}, Lcom/ali/telescope/util/a;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 201
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/h/b;->application:Landroid/app/Application;

    const-string v3, ""

    invoke-static {v2, v3}, Lcom/ali/telescope/util/c;->c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/cacheappversion"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    return-void

    .line 205
    :cond_0
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 206
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_4

    const/4 v1, 0x0

    .line 209
    :try_start_0
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/FileReader;

    invoke-direct {v5, v2}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 210
    :try_start_1
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x0

    if-eqz v0, :cond_2

    .line 212
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 213
    iput-boolean v5, p0, Lcom/ali/telescope/internal/plugins/h/b;->S:Z

    goto :goto_0

    .line 215
    :cond_1
    iput-boolean v3, p0, Lcom/ali/telescope/internal/plugins/h/b;->S:Z

    .line 216
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 217
    invoke-direct {p0, v2, v0}, Lcom/ali/telescope/internal/plugins/h/b;->a(Ljava/io/File;Ljava/lang/String;)V

    :cond_2
    :goto_0
    const-string v2, "StartPrefPlugin"

    new-array v3, v3, [Ljava/lang/String;

    .line 220
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Saved Version= "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", version="

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, v3, v5

    invoke-static {v2, v3}, Lcom/ali/telescope/util/TelescopeLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 226
    :try_start_2
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_3

    :catchall_0
    move-exception v0

    move-object v1, v4

    goto :goto_1

    :catchall_1
    move-exception v0

    .line 222
    :goto_1
    :try_start_3
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v1, :cond_5

    .line 226
    :try_start_4
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_3

    :catch_0
    move-exception v0

    .line 228
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_3

    :catchall_2
    move-exception v0

    if-eqz v1, :cond_3

    .line 226
    :try_start_5
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1

    goto :goto_2

    :catch_1
    move-exception v1

    .line 228
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    .line 229
    :cond_3
    :goto_2
    throw v0

    .line 233
    :cond_4
    iput-boolean v3, p0, Lcom/ali/telescope/internal/plugins/h/b;->S:Z

    .line 234
    invoke-direct {p0, v2, v0}, Lcom/ali/telescope/internal/plugins/h/b;->a(Ljava/io/File;Ljava/lang/String;)V

    :cond_5
    :goto_3
    return-void
.end method

.method private v()V
    .locals 0

    return-void
.end method

.method private w()V
    .locals 11

    .line 265
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 266
    iget-wide v2, p0, Lcom/ali/telescope/internal/plugins/h/b;->B:J

    .line 268
    sget-boolean v4, Lcom/ali/telescope/internal/plugins/h/b;->G:Z

    if-nez v4, :cond_0

    .line 269
    iget-wide v2, p0, Lcom/ali/telescope/internal/plugins/h/b;->M:J

    .line 271
    :cond_0
    sput-wide v2, Lcom/ali/telescope/internal/plugins/h/e;->O:J

    .line 274
    sget-boolean v4, Lcom/ali/telescope/internal/plugins/h/b;->G:Z

    const-wide/16 v5, 0x0

    if-eqz v4, :cond_2

    .line 275
    sget-wide v7, Lcom/ali/telescope/util/a/a;->aj:J

    cmp-long v4, v7, v5

    if-nez v4, :cond_1

    .line 276
    invoke-static {}, Lcom/ali/telescope/util/a/a;->a()Lcom/ali/telescope/internal/plugins/c/c;

    .line 278
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    sget-wide v9, Lcom/ali/telescope/util/a/a;->aj:J

    sub-long/2addr v7, v9

    goto :goto_0

    :cond_2
    move-wide v7, v5

    :goto_0
    sub-long v2, v0, v2

    .line 283
    sget-boolean v4, Lcom/ali/telescope/internal/plugins/h/b;->G:Z

    if-eqz v4, :cond_3

    sub-long v9, v7, v2

    long-to-int v4, v9

    int-to-long v9, v4

    .line 284
    sput-wide v9, Lcom/ali/telescope/internal/plugins/h/e;->N:J

    :cond_3
    cmp-long v4, v7, v5

    if-lez v4, :cond_4

    cmp-long v4, v7, v2

    if-lez v4, :cond_4

    sub-long/2addr v7, v2

    const-wide/16 v4, 0x1388

    cmp-long v6, v7, v4

    if-gtz v6, :cond_4

    .line 288
    sget-wide v4, Lcom/ali/telescope/internal/plugins/h/e;->N:J

    const-wide/16 v6, 0x2

    div-long/2addr v4, v6

    add-long/2addr v0, v4

    .line 289
    sput-wide v0, Lcom/ali/telescope/internal/plugins/h/e;->P:J

    .line 290
    sput-wide v2, Lcom/ali/telescope/internal/plugins/h/e;->Q:J

    goto :goto_1

    .line 292
    :cond_4
    sput-wide v0, Lcom/ali/telescope/internal/plugins/h/e;->P:J

    .line 293
    sput-wide v2, Lcom/ali/telescope/internal/plugins/h/e;->Q:J

    :goto_1
    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/String;

    .line 295
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "StartTimeS :"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v7, p0, Lcom/ali/telescope/internal/plugins/h/b;->B:J

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, ", EndTimeS : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", Duration :"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    aput-object v0, v5, v1

    const-string v0, "StartPrefPlugin"

    invoke-static {v0, v5}, Lcom/ali/telescope/util/TelescopeLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 296
    sget-boolean v0, Lcom/ali/telescope/internal/plugins/h/b;->G:Z

    sput-boolean v0, Lcom/ali/telescope/internal/plugins/h/e;->U:Z

    .line 298
    iget-boolean v0, p0, Lcom/ali/telescope/internal/plugins/h/b;->S:Z

    if-eqz v0, :cond_5

    .line 299
    sput-byte v1, Lcom/ali/telescope/internal/plugins/h/e;->a:B

    goto :goto_2

    .line 300
    :cond_5
    sget-boolean v0, Lcom/ali/telescope/internal/plugins/h/b;->G:Z

    if-eqz v0, :cond_6

    .line 301
    sput-byte v4, Lcom/ali/telescope/internal/plugins/h/e;->a:B

    goto :goto_2

    :cond_6
    const/4 v0, 0x2

    .line 303
    sput-byte v0, Lcom/ali/telescope/internal/plugins/h/e;->a:B

    .line 306
    :goto_2
    iget-boolean v0, p0, Lcom/ali/telescope/internal/plugins/h/b;->Q:Z

    if-nez v0, :cond_7

    .line 307
    new-instance v0, Lcom/ali/telescope/internal/plugins/h/e;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Lcom/ali/telescope/internal/plugins/h/e;-><init>(J)V

    .line 308
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/h/b;->e:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    invoke-interface {v1}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->getBeanReport()Lcom/ali/telescope/base/report/IBeanReport;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/ali/telescope/base/report/IBeanReport;->send(Lcom/ali/telescope/base/report/IReportBean;)V

    .line 311
    :cond_7
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/h/b;->e:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    new-instance v1, Lcom/ali/telescope/base/event/StartUpEvent;

    invoke-direct {v1}, Lcom/ali/telescope/base/event/StartUpEvent;-><init>()V

    invoke-interface {v0, v1}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->broadcastEvent(Lcom/ali/telescope/base/event/Event;)V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/app/Application;Lcom/ali/telescope/base/plugin/ITelescopeContext;Lorg/json/JSONObject;)V
    .locals 2

    .line 100
    iput-object p2, p0, Lcom/ali/telescope/internal/plugins/h/b;->e:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    .line 101
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/h/b;->application:Landroid/app/Application;

    .line 102
    sget-object p2, Lcom/ali/telescope/data/AppConfig;->bootActivityNameList:Ljava/util/ArrayList;

    iput-object p2, p0, Lcom/ali/telescope/internal/plugins/h/b;->bootActivityNameList:Ljava/util/ArrayList;

    if-eqz p2, :cond_0

    .line 103
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-lez p2, :cond_0

    .line 104
    iget-object p2, p0, Lcom/ali/telescope/internal/plugins/h/b;->bootActivityNameList:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    new-array p2, p2, [Z

    iput-object p2, p0, Lcom/ali/telescope/internal/plugins/h/b;->b:[Z

    .line 108
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    iput-wide p2, p0, Lcom/ali/telescope/internal/plugins/h/b;->B:J

    .line 110
    new-instance p2, Lcom/ali/telescope/internal/plugins/h/a;

    invoke-direct {p2}, Lcom/ali/telescope/internal/plugins/h/a;-><init>()V

    iput-object p2, p0, Lcom/ali/telescope/internal/plugins/h/b;->a:Lcom/ali/telescope/internal/plugins/h/a;

    .line 111
    invoke-virtual {p2}, Lcom/ali/telescope/internal/plugins/h/a;->s()V

    .line 113
    new-instance p2, Lcom/ali/telescope/internal/plugins/h/d;

    invoke-static {}, Lcom/ali/telescope/util/m;->getTime()J

    move-result-wide v0

    invoke-direct {p2, v0, v1}, Lcom/ali/telescope/internal/plugins/h/d;-><init>(J)V

    .line 114
    iget-object p3, p0, Lcom/ali/telescope/internal/plugins/h/b;->e:Lcom/ali/telescope/base/plugin/ITelescopeContext;

    invoke-interface {p3}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->getBeanReport()Lcom/ali/telescope/base/report/IBeanReport;

    move-result-object p3

    invoke-interface {p3, p2}, Lcom/ali/telescope/base/report/IBeanReport;->send(Lcom/ali/telescope/base/report/IReportBean;)V

    .line 116
    new-instance p2, Lcom/ali/telescope/internal/plugins/h/b$1;

    invoke-direct {p2, p0}, Lcom/ali/telescope/internal/plugins/h/b$1;-><init>(Lcom/ali/telescope/internal/plugins/h/b;)V

    invoke-virtual {p1, p2}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 194
    invoke-direct {p0}, Lcom/ali/telescope/internal/plugins/h/b;->v()V

    .line 196
    invoke-direct {p0}, Lcom/ali/telescope/internal/plugins/h/b;->u()V

    return-void
.end method

.method public onDestroy()V
    .locals 0

    return-void
.end method

.method public onEvent(ILcom/ali/telescope/base/event/Event;)V
    .locals 0

    return-void
.end method

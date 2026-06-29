.class public final Lcom/autonavi/aps/amapapi/restruct/g;
.super Ljava/lang/Object;
.source "HistoryLocationRecorder.java"


# instance fields
.field private a:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/autonavi/aps/amapapi/restruct/f;",
            ">;"
        }
    .end annotation
.end field

.field private b:Ljava/io/File;

.field private c:Z

.field private d:Landroid/os/Handler;

.field private e:Ljava/lang/String;

.field private f:Z

.field private g:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;)V
    .locals 2

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/g;->a:Ljava/util/LinkedList;

    const/4 v0, 0x0

    .line 34
    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/g;->c:Z

    const/4 v0, 0x0

    .line 36
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/g;->e:Ljava/lang/String;

    .line 234
    new-instance v0, Lcom/autonavi/aps/amapapi/restruct/g$1;

    invoke-direct {v0, p0}, Lcom/autonavi/aps/amapapi/restruct/g$1;-><init>(Lcom/autonavi/aps/amapapi/restruct/g;)V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/g;->g:Ljava/lang/Runnable;

    .line 43
    iput-object p2, p0, Lcom/autonavi/aps/amapapi/restruct/g;->d:Landroid/os/Handler;

    .line 46
    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    .line 47
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/g;->e:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 48
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/utils/i;->l(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/g;->e:Ljava/lang/String;

    .line 51
    :cond_0
    :try_start_0
    new-instance p1, Ljava/io/File;

    const-string v0, "hisloc"

    invoke-direct {p1, p2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/g;->b:Ljava/io/File;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 53
    invoke-static {p1}, Lcom/amap/api/col/3l/kv;->a(Ljava/lang/Throwable;)V

    .line 55
    :goto_0
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/g;->a()V

    .line 56
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/g;->d:Landroid/os/Handler;

    if-eqz p1, :cond_1

    .line 57
    iget-object p2, p0, Lcom/autonavi/aps/amapapi/restruct/g;->g:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 58
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/g;->d:Landroid/os/Handler;

    iget-object p2, p0, Lcom/autonavi/aps/amapapi/restruct/g;->g:Ljava/lang/Runnable;

    const-wide/32 v0, 0xea60

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void
.end method

.method private a()V
    .locals 4

    .line 193
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/g;->a:Ljava/util/LinkedList;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    if-lez v0, :cond_0

    return-void

    .line 196
    :cond_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/g;->b:Ljava/io/File;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/i;->a(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    .line 197
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 200
    :try_start_0
    new-instance v2, Ljava/lang/String;

    invoke-static {v1}, Lcom/amap/api/col/3l/fn;->b(Ljava/lang/String;)[B

    move-result-object v1

    iget-object v3, p0, Lcom/autonavi/aps/amapapi/restruct/g;->e:Ljava/lang/String;

    invoke-static {v1, v3}, Lcom/autonavi/aps/amapapi/security/a;->b([BLjava/lang/String;)[B

    move-result-object v1

    const-string v3, "UTF-8"

    invoke-direct {v2, v1, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 202
    new-instance v1, Lcom/autonavi/aps/amapapi/restruct/f;

    invoke-direct {v1}, Lcom/autonavi/aps/amapapi/restruct/f;-><init>()V

    .line 203
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Lcom/autonavi/aps/amapapi/restruct/f;->a(Lorg/json/JSONObject;)V

    .line 205
    iget-object v2, p0, Lcom/autonavi/aps/amapapi/restruct/g;->a:Ljava/util/LinkedList;

    invoke-virtual {v2, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 212
    invoke-virtual {v1}, Lorg/json/JSONException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception v1

    .line 210
    invoke-virtual {v1}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method static synthetic a(Lcom/autonavi/aps/amapapi/restruct/g;)Z
    .locals 0

    .line 29
    iget-boolean p0, p0, Lcom/autonavi/aps/amapapi/restruct/g;->c:Z

    return p0
.end method

.method private b()V
    .locals 5

    .line 218
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 219
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/g;->a:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/autonavi/aps/amapapi/restruct/f;

    .line 222
    :try_start_0
    invoke-virtual {v2}, Lcom/autonavi/aps/amapapi/restruct/f;->a()Ljava/lang/String;

    move-result-object v2

    .line 223
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "UTF-8"

    invoke-virtual {v2, v4}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    iget-object v4, p0, Lcom/autonavi/aps/amapapi/restruct/g;->e:Ljava/lang/String;

    invoke-static {v2, v4}, Lcom/autonavi/aps/amapapi/security/a;->a([BLjava/lang/String;)[B

    move-result-object v2

    invoke-static {v2}, Lcom/amap/api/col/3l/fn;->b([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 225
    invoke-virtual {v2}, Ljava/io/UnsupportedEncodingException;->printStackTrace()V

    goto :goto_0

    .line 228
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 229
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 230
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/g;->b:Ljava/io/File;

    invoke-static {v1, v0}, Lcom/autonavi/aps/amapapi/utils/i;->a(Ljava/io/File;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method static synthetic b(Lcom/autonavi/aps/amapapi/restruct/g;)Z
    .locals 0

    .line 29
    iget-boolean p0, p0, Lcom/autonavi/aps/amapapi/restruct/g;->f:Z

    return p0
.end method

.method private static b(Ljava/util/ArrayList;Ljava/util/ArrayList;)Z
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/autonavi/aps/amapapi/restruct/d;",
            ">;",
            "Ljava/util/ArrayList<",
            "Lcom/amap/api/col/3l/ks;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x1

    if-eqz p0, :cond_3

    .line 176
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-gtz v1, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_3

    .line 179
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-gtz v1, :cond_1

    goto :goto_0

    .line 182
    :cond_1
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    int-to-long v1, p0

    const-wide/16 v3, 0x4

    const/4 p0, 0x0

    cmp-long v5, v1, v3

    if-ltz v5, :cond_2

    return p0

    .line 185
    :cond_2
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    int-to-long v1, p1

    const-wide/16 v3, 0x14

    cmp-long p1, v1, v3

    if-ltz p1, :cond_3

    return p0

    :cond_3
    :goto_0
    return v0
.end method

.method static synthetic c(Lcom/autonavi/aps/amapapi/restruct/g;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/g;->b()V

    return-void
.end method

.method static synthetic d(Lcom/autonavi/aps/amapapi/restruct/g;)Z
    .locals 1

    const/4 v0, 0x0

    .line 29
    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/g;->f:Z

    return v0
.end method

.method static synthetic e(Lcom/autonavi/aps/amapapi/restruct/g;)Landroid/os/Handler;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/autonavi/aps/amapapi/restruct/g;->d:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic f(Lcom/autonavi/aps/amapapi/restruct/g;)Ljava/lang/Runnable;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/autonavi/aps/amapapi/restruct/g;->g:Ljava/lang/Runnable;

    return-object p0
.end method


# virtual methods
.method public final a(Ljava/util/ArrayList;Ljava/util/ArrayList;)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/autonavi/aps/amapapi/restruct/d;",
            ">;",
            "Ljava/util/ArrayList<",
            "Lcom/amap/api/col/3l/ks;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/autonavi/aps/amapapi/restruct/f;",
            ">;"
        }
    .end annotation

    .line 150
    invoke-static {p1, p2}, Lcom/autonavi/aps/amapapi/restruct/g;->b(Ljava/util/ArrayList;Ljava/util/ArrayList;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 151
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    .line 152
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 154
    iget-object v2, p0, Lcom/autonavi/aps/amapapi/restruct/g;->a:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/autonavi/aps/amapapi/restruct/f;

    .line 157
    iget-wide v4, v3, Lcom/autonavi/aps/amapapi/restruct/f;->d:J

    sub-long v4, p1, v4

    const-wide v6, 0x50775d800L

    cmp-long v8, v4, v6

    if-gez v8, :cond_1

    .line 158
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    :cond_1
    const/16 v3, 0xa

    if-ne v1, v3, :cond_0

    :cond_2
    return-object v0

    :cond_3
    const/4 p1, 0x0

    return-object p1
.end method

.method public final a(Lcom/autonavi/aps/amapapi/restruct/f;)V
    .locals 11

    .line 87
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/g;->a:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v3, v2

    const/4 v4, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/autonavi/aps/amapapi/restruct/f;

    .line 88
    iget v7, v5, Lcom/autonavi/aps/amapapi/restruct/f;->a:I

    if-ne v7, v6, :cond_0

    if-nez v3, :cond_1

    move-object v3, v5

    :cond_1
    add-int/lit8 v4, v4, 0x1

    move-object v2, v5

    goto :goto_0

    :cond_2
    if-eqz v2, :cond_3

    .line 99
    new-instance v0, Landroid/location/Location;

    const-string v5, "gps"

    invoke-direct {v0, v5}, Landroid/location/Location;-><init>(Ljava/lang/String;)V

    .line 100
    iget-wide v7, p1, Lcom/autonavi/aps/amapapi/restruct/f;->d:J

    iget-wide v9, v2, Lcom/autonavi/aps/amapapi/restruct/f;->d:J

    sub-long/2addr v7, v9

    const-wide/16 v9, 0x4e20

    cmp-long v0, v7, v9

    if-gez v0, :cond_3

    const/4 v0, 0x4

    new-array v0, v0, [D

    iget-wide v7, p1, Lcom/autonavi/aps/amapapi/restruct/f;->b:D

    aput-wide v7, v0, v1

    iget-wide v7, p1, Lcom/autonavi/aps/amapapi/restruct/f;->c:D

    aput-wide v7, v0, v6

    const/4 v1, 0x2

    iget-wide v7, v2, Lcom/autonavi/aps/amapapi/restruct/f;->b:D

    aput-wide v7, v0, v1

    const/4 v1, 0x3

    iget-wide v7, v2, Lcom/autonavi/aps/amapapi/restruct/f;->c:D

    aput-wide v7, v0, v1

    .line 101
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/i;->a([D)F

    move-result v0

    const/high16 v1, 0x41a00000    # 20.0f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_3

    return-void

    :cond_3
    int-to-long v0, v4

    const-wide/16 v4, 0x5

    cmp-long v2, v0, v4

    if-ltz v2, :cond_4

    .line 108
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/g;->a:Ljava/util/LinkedList;

    invoke-virtual {v0, v3}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z

    .line 112
    :cond_4
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/g;->a:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    int-to-long v0, v0

    const-wide/16 v2, 0xa

    cmp-long v4, v0, v2

    if-ltz v4, :cond_5

    .line 113
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/g;->a:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    .line 115
    :cond_5
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/g;->a:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 116
    iput-boolean v6, p0, Lcom/autonavi/aps/amapapi/restruct/g;->f:Z

    return-void
.end method

.method public final a(Z)V
    .locals 1

    if-nez p1, :cond_0

    .line 72
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/g;->g:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 74
    :cond_0
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/g;->d:Landroid/os/Handler;

    if-eqz p1, :cond_1

    .line 75
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/g;->g:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_1
    const/4 p1, 0x1

    .line 77
    iput-boolean p1, p0, Lcom/autonavi/aps/amapapi/restruct/g;->c:Z

    return-void
.end method

.method public final b(Lcom/autonavi/aps/amapapi/restruct/f;)V
    .locals 9

    .line 123
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/g;->a:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    if-lez v0, :cond_5

    .line 125
    iget v0, p1, Lcom/autonavi/aps/amapapi/restruct/f;->a:I

    const/4 v1, 0x6

    const/4 v2, 0x1

    const-wide/16 v3, 0xa

    if-eq v0, v1, :cond_2

    iget v0, p1, Lcom/autonavi/aps/amapapi/restruct/f;->a:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 138
    :cond_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/g;->a:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 139
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/g;->a:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    int-to-long v0, v0

    cmp-long v5, v0, v3

    if-ltz v5, :cond_1

    .line 140
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/g;->a:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    .line 142
    :cond_1
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/g;->a:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 143
    iput-boolean v2, p0, Lcom/autonavi/aps/amapapi/restruct/g;->f:Z

    goto :goto_1

    .line 126
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/g;->a:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->getLast()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/autonavi/aps/amapapi/restruct/f;

    .line 127
    iget-wide v5, v0, Lcom/autonavi/aps/amapapi/restruct/f;->c:D

    iget-wide v7, p1, Lcom/autonavi/aps/amapapi/restruct/f;->c:D

    cmpl-double v1, v5, v7

    if-nez v1, :cond_3

    iget-wide v5, v0, Lcom/autonavi/aps/amapapi/restruct/f;->b:D

    iget-wide v7, p1, Lcom/autonavi/aps/amapapi/restruct/f;->b:D

    cmpl-double v1, v5, v7

    if-nez v1, :cond_3

    iget v0, v0, Lcom/autonavi/aps/amapapi/restruct/f;->e:I

    iget v1, p1, Lcom/autonavi/aps/amapapi/restruct/f;->e:I

    if-eq v0, v1, :cond_5

    .line 131
    :cond_3
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/g;->a:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    int-to-long v0, v0

    cmp-long v5, v0, v3

    if-ltz v5, :cond_4

    .line 132
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/g;->a:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    .line 134
    :cond_4
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/g;->a:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 135
    iput-boolean v2, p0, Lcom/autonavi/aps/amapapi/restruct/g;->f:Z

    :cond_5
    :goto_1
    return-void
.end method

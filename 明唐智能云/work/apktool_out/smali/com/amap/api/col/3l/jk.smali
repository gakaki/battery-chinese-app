.class public final Lcom/amap/api/col/3l/jk;
.super Lcom/amap/api/col/3l/jh;
.source "UploadBufferBuilder.java"


# static fields
.field private static b:Lcom/amap/api/col/3l/jk;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 20
    new-instance v0, Lcom/amap/api/col/3l/jk;

    invoke-direct {v0}, Lcom/amap/api/col/3l/jk;-><init>()V

    sput-object v0, Lcom/amap/api/col/3l/jk;->b:Lcom/amap/api/col/3l/jk;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    const/16 v0, 0x1400

    .line 27
    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/jh;-><init>(I)V

    return-void
.end method

.method private static a(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    if-nez p0, :cond_0

    const-string p0, ""

    :cond_0
    return-object p0
.end method

.method public static b()Lcom/amap/api/col/3l/jk;
    .locals 1

    .line 23
    sget-object v0, Lcom/amap/api/col/3l/jk;->b:Lcom/amap/api/col/3l/jk;

    return-object v0
.end method


# virtual methods
.method public final a([B[BLjava/util/List;)[B
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B",
            "Ljava/util/List<",
            "+",
            "Lcom/amap/api/col/3l/jo;",
            ">;)[B"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p3, :cond_0

    return-object v0

    .line 43
    :cond_0
    :try_start_0
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_3

    if-eqz p1, :cond_3

    .line 45
    invoke-virtual {p0}, Lcom/amap/api/col/3l/jk;->a()Lcom/amap/api/col/3l/jh;

    .line 46
    iget-object v2, p0, Lcom/amap/api/col/3l/jk;->a:Lcom/amap/api/col/3l/jj;

    invoke-static {v2, p1}, Lcom/amap/api/col/3l/jr;->a(Lcom/amap/api/col/3l/lc;[B)I

    move-result p1

    .line 47
    new-array v2, v1, [I

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v1, :cond_1

    .line 49
    invoke-interface {p3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/amap/api/col/3l/jo;

    .line 50
    iget-object v6, p0, Lcom/amap/api/col/3l/jk;->a:Lcom/amap/api/col/3l/jj;

    invoke-virtual {v5}, Lcom/amap/api/col/3l/jo;->b()[B

    move-result-object v7

    invoke-static {v6, v7}, Lcom/amap/api/col/3l/jw;->a(Lcom/amap/api/col/3l/lc;[B)I

    move-result v6

    .line 51
    iget-object v7, p0, Lcom/amap/api/col/3l/jk;->a:Lcom/amap/api/col/3l/jj;

    invoke-virtual {v5}, Lcom/amap/api/col/3l/jo;->a()I

    move-result v5

    int-to-byte v5, v5

    invoke-static {v7, v5, v6}, Lcom/amap/api/col/3l/jw;->a(Lcom/amap/api/col/3l/lc;BI)I

    move-result v5

    aput v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 53
    :cond_1
    iget-object p3, p0, Lcom/amap/api/col/3l/jk;->a:Lcom/amap/api/col/3l/jj;

    invoke-static {p3, v2}, Lcom/amap/api/col/3l/jr;->a(Lcom/amap/api/col/3l/lc;[I)I

    move-result p3

    if-eqz p2, :cond_2

    .line 57
    iget-object v1, p0, Lcom/amap/api/col/3l/jk;->a:Lcom/amap/api/col/3l/jj;

    invoke-static {v1, p2}, Lcom/amap/api/col/3l/jr;->b(Lcom/amap/api/col/3l/lc;[B)I

    move-result v3

    .line 59
    :cond_2
    iget-object p2, p0, Lcom/amap/api/col/3l/jk;->a:Lcom/amap/api/col/3l/jj;

    invoke-static {p2, p1, v3, p3}, Lcom/amap/api/col/3l/jr;->a(Lcom/amap/api/col/3l/lc;III)I

    move-result p1

    .line 60
    iget-object p2, p0, Lcom/amap/api/col/3l/jk;->a:Lcom/amap/api/col/3l/jj;

    invoke-virtual {p2, p1}, Lcom/amap/api/col/3l/jj;->c(I)V

    .line 61
    iget-object p1, p0, Lcom/amap/api/col/3l/jk;->a:Lcom/amap/api/col/3l/jj;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/jj;->c()[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 64
    invoke-static {p1}, Lcom/amap/api/col/3l/kv;->a(Ljava/lang/Throwable;)V

    :cond_3
    :goto_1
    return-object v0
.end method

.method public final c()[B
    .locals 18

    move-object/from16 v1, p0

    .line 72
    invoke-super/range {p0 .. p0}, Lcom/amap/api/col/3l/jh;->a()Lcom/amap/api/col/3l/jh;

    .line 74
    :try_start_0
    iget-object v0, v1, Lcom/amap/api/col/3l/jk;->a:Lcom/amap/api/col/3l/jj;

    invoke-static {}, Lcom/amap/api/col/3l/kt;->f()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/col/3l/jj;->a(Ljava/lang/CharSequence;)I

    move-result v5

    .line 75
    iget-object v0, v1, Lcom/amap/api/col/3l/jk;->a:Lcom/amap/api/col/3l/jj;

    invoke-static {}, Lcom/amap/api/col/3l/kt;->c()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/col/3l/jj;->a(Ljava/lang/CharSequence;)I

    move-result v6

    .line 76
    iget-object v0, v1, Lcom/amap/api/col/3l/jk;->a:Lcom/amap/api/col/3l/jj;

    invoke-static {}, Lcom/amap/api/col/3l/kt;->i()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/col/3l/jj;->a(Ljava/lang/CharSequence;)I

    move-result v8

    .line 77
    iget-object v0, v1, Lcom/amap/api/col/3l/jk;->a:Lcom/amap/api/col/3l/jj;

    invoke-static {}, Lcom/amap/api/col/3l/kt;->h()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/col/3l/jj;->a(Ljava/lang/CharSequence;)I

    move-result v9

    .line 78
    iget-object v0, v1, Lcom/amap/api/col/3l/jk;->a:Lcom/amap/api/col/3l/jj;

    invoke-static {}, Lcom/amap/api/col/3l/kt;->g()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/amap/api/col/3l/jk;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/col/3l/jj;->a(Ljava/lang/CharSequence;)I

    move-result v10

    .line 79
    iget-object v0, v1, Lcom/amap/api/col/3l/jk;->a:Lcom/amap/api/col/3l/jj;

    invoke-static {}, Lcom/amap/api/col/3l/kt;->j()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/amap/api/col/3l/jk;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/col/3l/jj;->a(Ljava/lang/CharSequence;)I

    move-result v11

    .line 80
    invoke-static {}, Lcom/amap/api/col/3l/kt;->n()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/amap/api/col/3l/ks;->a(Ljava/lang/String;)J

    move-result-wide v12

    .line 81
    iget-object v0, v1, Lcom/amap/api/col/3l/jk;->a:Lcom/amap/api/col/3l/jj;

    invoke-static {}, Lcom/amap/api/col/3l/kt;->l()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/col/3l/jj;->a(Ljava/lang/CharSequence;)I

    move-result v14

    .line 82
    iget-object v0, v1, Lcom/amap/api/col/3l/jk;->a:Lcom/amap/api/col/3l/jj;

    invoke-static {}, Lcom/amap/api/col/3l/kt;->k()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/col/3l/jj;->a(Ljava/lang/CharSequence;)I

    move-result v15

    .line 83
    iget-object v0, v1, Lcom/amap/api/col/3l/jk;->a:Lcom/amap/api/col/3l/jj;

    invoke-static {}, Lcom/amap/api/col/3l/kt;->d()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/col/3l/jj;->a(Ljava/lang/CharSequence;)I

    move-result v16

    .line 84
    iget-object v0, v1, Lcom/amap/api/col/3l/jk;->a:Lcom/amap/api/col/3l/jj;

    invoke-static {}, Lcom/amap/api/col/3l/kt;->e()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/col/3l/jj;->a(Ljava/lang/CharSequence;)I

    move-result v17

    .line 86
    iget-object v3, v1, Lcom/amap/api/col/3l/jk;->a:Lcom/amap/api/col/3l/jj;

    .line 87
    invoke-static {}, Lcom/amap/api/col/3l/kt;->a()B

    move-result v4

    .line 90
    invoke-static {}, Lcom/amap/api/col/3l/kt;->m()I

    move-result v0

    int-to-byte v7, v0

    .line 86
    invoke-static/range {v3 .. v17}, Lcom/amap/api/col/3l/ku;->a(Lcom/amap/api/col/3l/lc;BIIBIIIIJIIII)I

    move-result v0

    .line 100
    iget-object v2, v1, Lcom/amap/api/col/3l/jk;->a:Lcom/amap/api/col/3l/jj;

    invoke-virtual {v2, v0}, Lcom/amap/api/col/3l/jj;->c(I)V

    .line 101
    iget-object v0, v1, Lcom/amap/api/col/3l/jk;->a:Lcom/amap/api/col/3l/jj;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/jj;->c()[B

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 103
    invoke-static {v0}, Lcom/amap/api/col/3l/kv;->a(Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

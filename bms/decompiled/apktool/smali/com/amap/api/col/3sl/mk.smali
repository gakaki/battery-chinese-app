.class public final Lcom/amap/api/col/3sl/mk;
.super Lcom/amap/api/col/3sl/mh;
.source "UploadBufferBuilder.java"


# static fields
.field private static b:Lcom/amap/api/col/3sl/mk;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 20
    new-instance v0, Lcom/amap/api/col/3sl/mk;

    invoke-direct {v0}, Lcom/amap/api/col/3sl/mk;-><init>()V

    sput-object v0, Lcom/amap/api/col/3sl/mk;->b:Lcom/amap/api/col/3sl/mk;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    const/16 v0, 0x1400

    .line 27
    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/mh;-><init>(I)V

    return-void
.end method

.method private static a(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    if-nez p0, :cond_0

    const-string p0, ""

    :cond_0
    return-object p0
.end method

.method public static b()Lcom/amap/api/col/3sl/mk;
    .locals 1

    sget-object v0, Lcom/amap/api/col/3sl/mk;->b:Lcom/amap/api/col/3sl/mk;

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
            "Lcom/amap/api/col/3sl/mo;",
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
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/mk;->a()Lcom/amap/api/col/3sl/mh;

    .line 46
    iget-object v2, p0, Lcom/amap/api/col/3sl/mk;->a:Lcom/amap/api/col/3sl/mj;

    invoke-static {v2, p1}, Lcom/amap/api/col/3sl/mr;->a(Lcom/amap/api/col/3sl/oc;[B)I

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

    check-cast v5, Lcom/amap/api/col/3sl/mo;

    .line 50
    iget-object v6, p0, Lcom/amap/api/col/3sl/mk;->a:Lcom/amap/api/col/3sl/mj;

    invoke-virtual {v5}, Lcom/amap/api/col/3sl/mo;->b()[B

    move-result-object v7

    invoke-static {v6, v7}, Lcom/amap/api/col/3sl/mw;->a(Lcom/amap/api/col/3sl/oc;[B)I

    move-result v6

    .line 51
    iget-object v7, p0, Lcom/amap/api/col/3sl/mk;->a:Lcom/amap/api/col/3sl/mj;

    invoke-virtual {v5}, Lcom/amap/api/col/3sl/mo;->a()I

    move-result v5

    int-to-byte v5, v5

    invoke-static {v7, v5, v6}, Lcom/amap/api/col/3sl/mw;->a(Lcom/amap/api/col/3sl/oc;BI)I

    move-result v5

    aput v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 53
    :cond_1
    iget-object p3, p0, Lcom/amap/api/col/3sl/mk;->a:Lcom/amap/api/col/3sl/mj;

    invoke-static {p3, v2}, Lcom/amap/api/col/3sl/mr;->a(Lcom/amap/api/col/3sl/oc;[I)I

    move-result p3

    if-eqz p2, :cond_2

    .line 57
    iget-object v1, p0, Lcom/amap/api/col/3sl/mk;->a:Lcom/amap/api/col/3sl/mj;

    invoke-static {v1, p2}, Lcom/amap/api/col/3sl/mr;->b(Lcom/amap/api/col/3sl/oc;[B)I

    move-result v3

    .line 59
    :cond_2
    iget-object p2, p0, Lcom/amap/api/col/3sl/mk;->a:Lcom/amap/api/col/3sl/mj;

    invoke-static {p2, p1, v3, p3}, Lcom/amap/api/col/3sl/mr;->a(Lcom/amap/api/col/3sl/oc;III)I

    move-result p1

    .line 60
    iget-object p2, p0, Lcom/amap/api/col/3sl/mk;->a:Lcom/amap/api/col/3sl/mj;

    invoke-virtual {p2, p1}, Lcom/amap/api/col/3sl/mj;->c(I)V

    .line 61
    iget-object p1, p0, Lcom/amap/api/col/3sl/mk;->a:Lcom/amap/api/col/3sl/mj;

    invoke-virtual {p1}, Lcom/amap/api/col/3sl/mj;->c()[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 64
    invoke-static {p1}, Lcom/amap/api/col/3sl/nv;->a(Ljava/lang/Throwable;)V

    :cond_3
    :goto_1
    return-object v0
.end method

.method public final c()[B
    .locals 18

    move-object/from16 v1, p0

    .line 72
    invoke-super/range {p0 .. p0}, Lcom/amap/api/col/3sl/mh;->a()Lcom/amap/api/col/3sl/mh;

    .line 74
    :try_start_0
    iget-object v0, v1, Lcom/amap/api/col/3sl/mk;->a:Lcom/amap/api/col/3sl/mj;

    invoke-static {}, Lcom/amap/api/col/3sl/nt;->f()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/col/3sl/mj;->a(Ljava/lang/CharSequence;)I

    move-result v5

    .line 75
    iget-object v0, v1, Lcom/amap/api/col/3sl/mk;->a:Lcom/amap/api/col/3sl/mj;

    invoke-static {}, Lcom/amap/api/col/3sl/nt;->c()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/col/3sl/mj;->a(Ljava/lang/CharSequence;)I

    move-result v6

    .line 76
    iget-object v0, v1, Lcom/amap/api/col/3sl/mk;->a:Lcom/amap/api/col/3sl/mj;

    invoke-static {}, Lcom/amap/api/col/3sl/nt;->i()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/col/3sl/mj;->a(Ljava/lang/CharSequence;)I

    move-result v8

    .line 77
    iget-object v0, v1, Lcom/amap/api/col/3sl/mk;->a:Lcom/amap/api/col/3sl/mj;

    invoke-static {}, Lcom/amap/api/col/3sl/nt;->h()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/col/3sl/mj;->a(Ljava/lang/CharSequence;)I

    move-result v9

    .line 78
    iget-object v0, v1, Lcom/amap/api/col/3sl/mk;->a:Lcom/amap/api/col/3sl/mj;

    invoke-static {}, Lcom/amap/api/col/3sl/nt;->g()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/amap/api/col/3sl/mk;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/col/3sl/mj;->a(Ljava/lang/CharSequence;)I

    move-result v10

    .line 79
    iget-object v0, v1, Lcom/amap/api/col/3sl/mk;->a:Lcom/amap/api/col/3sl/mj;

    invoke-static {}, Lcom/amap/api/col/3sl/nt;->j()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/amap/api/col/3sl/mk;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/col/3sl/mj;->a(Ljava/lang/CharSequence;)I

    move-result v11

    .line 80
    invoke-static {}, Lcom/amap/api/col/3sl/nt;->n()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/amap/api/col/3sl/ns;->a(Ljava/lang/String;)J

    move-result-wide v12

    .line 81
    iget-object v0, v1, Lcom/amap/api/col/3sl/mk;->a:Lcom/amap/api/col/3sl/mj;

    invoke-static {}, Lcom/amap/api/col/3sl/nt;->l()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/col/3sl/mj;->a(Ljava/lang/CharSequence;)I

    move-result v14

    .line 82
    iget-object v0, v1, Lcom/amap/api/col/3sl/mk;->a:Lcom/amap/api/col/3sl/mj;

    invoke-static {}, Lcom/amap/api/col/3sl/nt;->k()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/col/3sl/mj;->a(Ljava/lang/CharSequence;)I

    move-result v15

    .line 83
    iget-object v0, v1, Lcom/amap/api/col/3sl/mk;->a:Lcom/amap/api/col/3sl/mj;

    invoke-static {}, Lcom/amap/api/col/3sl/nt;->d()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/col/3sl/mj;->a(Ljava/lang/CharSequence;)I

    move-result v16

    .line 84
    iget-object v0, v1, Lcom/amap/api/col/3sl/mk;->a:Lcom/amap/api/col/3sl/mj;

    invoke-static {}, Lcom/amap/api/col/3sl/nt;->e()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/col/3sl/mj;->a(Ljava/lang/CharSequence;)I

    move-result v17

    .line 86
    iget-object v3, v1, Lcom/amap/api/col/3sl/mk;->a:Lcom/amap/api/col/3sl/mj;

    .line 87
    invoke-static {}, Lcom/amap/api/col/3sl/nt;->a()B

    move-result v4

    .line 90
    invoke-static {}, Lcom/amap/api/col/3sl/nt;->m()I

    move-result v0

    int-to-byte v7, v0

    .line 86
    invoke-static/range {v3 .. v17}, Lcom/amap/api/col/3sl/nu;->a(Lcom/amap/api/col/3sl/oc;BIIBIIIIJIIII)I

    move-result v0

    .line 100
    iget-object v2, v1, Lcom/amap/api/col/3sl/mk;->a:Lcom/amap/api/col/3sl/mj;

    invoke-virtual {v2, v0}, Lcom/amap/api/col/3sl/mj;->c(I)V

    .line 101
    iget-object v0, v1, Lcom/amap/api/col/3sl/mk;->a:Lcom/amap/api/col/3sl/mj;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/mj;->c()[B

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 103
    invoke-static {v0}, Lcom/amap/api/col/3sl/nv;->a(Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

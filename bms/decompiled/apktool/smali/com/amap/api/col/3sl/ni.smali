.class public final Lcom/amap/api/col/3sl/ni;
.super Ljava/lang/Object;
.source "OpenSdkCollectionManagerProxy.java"


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/amap/api/col/3sl/ny;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    invoke-static {}, Lcom/amap/api/col/3sl/nt;->b()V

    .line 35
    invoke-static {p4}, Lcom/amap/api/col/3sl/nt;->d(Ljava/lang/String;)V

    const-string p4, "74"

    .line 36
    invoke-static {p4}, Lcom/amap/api/col/3sl/nt;->f(Ljava/lang/String;)V

    const-string p4, "v74"

    .line 37
    invoke-static {p4}, Lcom/amap/api/col/3sl/nt;->e(Ljava/lang/String;)V

    .line 38
    invoke-static {p1}, Lcom/amap/api/col/3sl/nt;->a(Ljava/lang/String;)V

    .line 39
    invoke-static {p2}, Lcom/amap/api/col/3sl/nt;->c(Ljava/lang/String;)V

    .line 40
    invoke-static {p3}, Lcom/amap/api/col/3sl/nt;->b(Ljava/lang/String;)V

    .line 41
    invoke-static {p5}, Lcom/amap/api/col/3sl/nk;->a(Lcom/amap/api/col/3sl/ny;)V

    return-void
.end method

.method public static a(Lcom/amap/api/col/3sl/mm$a;)Lcom/amap/api/col/3sl/mo;
    .locals 1

    .line 52
    invoke-static {}, Lcom/amap/api/col/3sl/mm;->a()Lcom/amap/api/col/3sl/mm;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/amap/api/col/3sl/mm;->a(Lcom/amap/api/col/3sl/mm$a;)Lcom/amap/api/col/3sl/mo;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/col/3sl/nl;",
            ">;)V"
        }
    .end annotation

    .line 96
    invoke-static {p0}, Lcom/amap/api/col/3sl/nh;->a(Ljava/util/List;)V

    return-void
.end method

.method public static a([B)Z
    .locals 0

    .line 89
    invoke-static {p0}, Lcom/amap/api/col/3sl/mp;->a([B)Z

    move-result p0

    return p0
.end method

.method public static a()[B
    .locals 1

    .line 62
    invoke-static {}, Lcom/amap/api/col/3sl/mk;->b()Lcom/amap/api/col/3sl/mk;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/mk;->c()[B

    move-result-object v0

    return-object v0
.end method

.method public static a([B[BLjava/util/List;)[B
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[B",
            "Ljava/util/List<",
            "Lcom/amap/api/col/3sl/mo;",
            ">;)[B"
        }
    .end annotation

    .line 76
    invoke-static {}, Lcom/amap/api/col/3sl/mk;->b()Lcom/amap/api/col/3sl/mk;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2}, Lcom/amap/api/col/3sl/mk;->a([B[BLjava/util/List;)[B

    move-result-object p0

    return-object p0
.end method

.method public static b()V
    .locals 0

    .line 201
    invoke-static {}, Lcom/amap/api/col/3sl/nk;->a()V

    return-void
.end method

.method public static b(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/col/3sl/ns;",
            ">;)V"
        }
    .end annotation

    .line 103
    invoke-static {p0}, Lcom/amap/api/col/3sl/nh;->b(Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public final a(I)Lcom/amap/api/col/3sl/ni;
    .locals 0

    .line 164
    invoke-static {p1}, Lcom/amap/api/col/3sl/nt;->a(I)V

    return-object p0
.end method

.method public final a(J)Lcom/amap/api/col/3sl/ni;
    .locals 0

    .line 177
    invoke-static {p1, p2}, Lcom/amap/api/col/3sl/nt;->a(J)V

    return-object p0
.end method

.method public final a(Ljava/lang/String;)Lcom/amap/api/col/3sl/ni;
    .locals 0

    .line 107
    invoke-static {p1}, Lcom/amap/api/col/3sl/nt;->g(Ljava/lang/String;)V

    return-object p0
.end method

.method public final b(Ljava/lang/String;)Lcom/amap/api/col/3sl/ni;
    .locals 0

    .line 113
    invoke-static {p1}, Lcom/amap/api/col/3sl/nt;->h(Ljava/lang/String;)V

    return-object p0
.end method

.method public final c(Ljava/lang/String;)Lcom/amap/api/col/3sl/ni;
    .locals 0

    .line 119
    invoke-static {p1}, Lcom/amap/api/col/3sl/nt;->i(Ljava/lang/String;)V

    return-object p0
.end method

.method public final d(Ljava/lang/String;)Lcom/amap/api/col/3sl/ni;
    .locals 0

    .line 125
    invoke-static {p1}, Lcom/amap/api/col/3sl/nt;->j(Ljava/lang/String;)V

    return-object p0
.end method

.method public final e(Ljava/lang/String;)Lcom/amap/api/col/3sl/ni;
    .locals 0

    .line 130
    invoke-static {p1}, Lcom/amap/api/col/3sl/nt;->k(Ljava/lang/String;)V

    return-object p0
.end method

.method public final f(Ljava/lang/String;)Lcom/amap/api/col/3sl/ni;
    .locals 0

    .line 136
    invoke-static {p1}, Lcom/amap/api/col/3sl/nt;->l(Ljava/lang/String;)V

    return-object p0
.end method

.method public final g(Ljava/lang/String;)Lcom/amap/api/col/3sl/ni;
    .locals 0

    .line 143
    invoke-static {p1}, Lcom/amap/api/col/3sl/nt;->m(Ljava/lang/String;)V

    return-object p0
.end method

.method public final h(Ljava/lang/String;)Lcom/amap/api/col/3sl/ni;
    .locals 0

    .line 150
    invoke-static {p1}, Lcom/amap/api/col/3sl/nt;->n(Ljava/lang/String;)V

    return-object p0
.end method

.method public final i(Ljava/lang/String;)Lcom/amap/api/col/3sl/ni;
    .locals 0

    .line 157
    invoke-static {p1}, Lcom/amap/api/col/3sl/nt;->o(Ljava/lang/String;)V

    return-object p0
.end method

.method public final j(Ljava/lang/String;)Lcom/amap/api/col/3sl/ni;
    .locals 0

    .line 170
    invoke-static {p1}, Lcom/amap/api/col/3sl/nt;->p(Ljava/lang/String;)V

    return-object p0
.end method

.method public final k(Ljava/lang/String;)Lcom/amap/api/col/3sl/ni;
    .locals 0

    .line 184
    invoke-static {p1}, Lcom/amap/api/col/3sl/nt;->q(Ljava/lang/String;)V

    return-object p0
.end method

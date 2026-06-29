.class public final Lcom/amap/api/col/3l/fw;
.super Ljava/lang/Object;
.source "AAIDCache.java"


# static fields
.field private static a:Ljava/lang/String; = "IVVVJRA=="

.field private static b:Ljava/lang/String; = "IT0FJRA=="

.field private static c:Ljava/lang/String; = "IQUFJRA=="

.field private static d:Ljava/lang/String; = "IYWR1dA=="

.field private static e:Ljava/lang/String; = "IVUFCQw=="

.field private static f:Ljava/lang/String; = "QUkVTRVRUT0tFTg=="

.field private static g:Ljava/lang/String; = "IS0VZVDE="

.field private static h:Ljava/lang/String; = "IS0VZVDI="

.field private static i:Ljava/lang/String; = "IS0VZVDM="

.field private static j:Ljava/lang/String; = "IS0VZUzE="

.field private static k:Ljava/lang/String; = "IS0VZUzI="

.field private static l:Ljava/lang/String; = "IS0VZUzM="

.field private static m:Ljava/lang/String; = "IS0VZUzQ="

.field private static n:Ljava/lang/String; = "IR0FJRA=="


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public static a(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 42
    sget-object v0, Lcom/amap/api/col/3l/fw;->a:Ljava/lang/String;

    const-string v1, "open_common"

    invoke-static {p0, v1, v0}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static a(Landroid/content/Context;J)V
    .locals 1

    const-string v0, "open_common"

    .line 97
    invoke-static {p0, v0}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 98
    sget-object v0, Lcom/amap/api/col/3l/fw;->d:Ljava/lang/String;

    invoke-interface {p0, v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 99
    invoke-static {p0}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/SharedPreferences$Editor;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 51
    sget-object v0, Lcom/amap/api/col/3l/fw;->a:Ljava/lang/String;

    const-string v1, "open_common"

    invoke-static {p0, v1, v0, p1}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static b(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 70
    sget-object v0, Lcom/amap/api/col/3l/fw;->b:Ljava/lang/String;

    const-string v1, "open_common"

    invoke-static {p0, v1, v0}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static b(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 61
    sget-object v0, Lcom/amap/api/col/3l/fw;->b:Ljava/lang/String;

    const-string v1, "open_common"

    invoke-static {p0, v1, v0, p1}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static c(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 88
    sget-object v0, Lcom/amap/api/col/3l/fw;->c:Ljava/lang/String;

    const-string v1, "open_common"

    invoke-static {p0, v1, v0}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static c(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 79
    sget-object v0, Lcom/amap/api/col/3l/fw;->c:Ljava/lang/String;

    const-string v1, "open_common"

    invoke-static {p0, v1, v0, p1}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static d(Landroid/content/Context;)J
    .locals 4

    .line 108
    sget-object v0, Lcom/amap/api/col/3l/fw;->d:Ljava/lang/String;

    const-string v1, "open_common"

    const-wide/16 v2, 0x0

    invoke-static {p0, v1, v0, v2, v3}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public static d(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 117
    sget-object v0, Lcom/amap/api/col/3l/fw;->e:Ljava/lang/String;

    const-string v1, "open_common"

    invoke-static {p0, v1, v0, p1}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static e(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 126
    sget-object v0, Lcom/amap/api/col/3l/fw;->e:Ljava/lang/String;

    const-string v1, "open_common"

    invoke-static {p0, v1, v0}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static e(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 135
    sget-object v0, Lcom/amap/api/col/3l/fw;->f:Ljava/lang/String;

    const-string v1, "open_common"

    invoke-static {p0, v1, v0, p1}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static f(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 144
    sget-object v0, Lcom/amap/api/col/3l/fw;->f:Ljava/lang/String;

    const-string v1, "open_common"

    invoke-static {p0, v1, v0}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static f(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 153
    sget-object v0, Lcom/amap/api/col/3l/fw;->g:Ljava/lang/String;

    const-string v1, "open_common"

    invoke-static {p0, v1, v0, p1}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static g(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 162
    sget-object v0, Lcom/amap/api/col/3l/fw;->g:Ljava/lang/String;

    const-string v1, "open_common"

    invoke-static {p0, v1, v0}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static g(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 166
    sget-object v0, Lcom/amap/api/col/3l/fw;->h:Ljava/lang/String;

    const-string v1, "open_common"

    invoke-static {p0, v1, v0, p1}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static h(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 169
    sget-object v0, Lcom/amap/api/col/3l/fw;->h:Ljava/lang/String;

    const-string v1, "open_common"

    invoke-static {p0, v1, v0}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static h(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 173
    sget-object v0, Lcom/amap/api/col/3l/fw;->i:Ljava/lang/String;

    const-string v1, "open_common"

    invoke-static {p0, v1, v0, p1}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static i(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 176
    sget-object v0, Lcom/amap/api/col/3l/fw;->i:Ljava/lang/String;

    const-string v1, "open_common"

    invoke-static {p0, v1, v0}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static i(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 180
    sget-object v0, Lcom/amap/api/col/3l/fw;->j:Ljava/lang/String;

    const-string v1, "open_common"

    invoke-static {p0, v1, v0, p1}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static j(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 183
    sget-object v0, Lcom/amap/api/col/3l/fw;->j:Ljava/lang/String;

    const-string v1, "open_common"

    invoke-static {p0, v1, v0}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static j(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 187
    sget-object v0, Lcom/amap/api/col/3l/fw;->k:Ljava/lang/String;

    const-string v1, "open_common"

    invoke-static {p0, v1, v0, p1}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static k(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 191
    sget-object v0, Lcom/amap/api/col/3l/fw;->k:Ljava/lang/String;

    const-string v1, "open_common"

    invoke-static {p0, v1, v0}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static k(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 195
    sget-object v0, Lcom/amap/api/col/3l/fw;->l:Ljava/lang/String;

    const-string v1, "open_common"

    invoke-static {p0, v1, v0, p1}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static l(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 198
    sget-object v0, Lcom/amap/api/col/3l/fw;->l:Ljava/lang/String;

    const-string v1, "open_common"

    invoke-static {p0, v1, v0}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static l(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 202
    sget-object v0, Lcom/amap/api/col/3l/fw;->m:Ljava/lang/String;

    const-string v1, "open_common"

    invoke-static {p0, v1, v0, p1}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static m(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 206
    sget-object v0, Lcom/amap/api/col/3l/fw;->m:Ljava/lang/String;

    const-string v1, "open_common"

    invoke-static {p0, v1, v0}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static m(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 215
    sget-object v0, Lcom/amap/api/col/3l/fw;->n:Ljava/lang/String;

    const-string v1, "open_common"

    invoke-static {p0, v1, v0, p1}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static n(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 224
    sget-object v0, Lcom/amap/api/col/3l/fw;->n:Ljava/lang/String;

    const-string v1, "open_common"

    invoke-static {p0, v1, v0}, Lcom/amap/api/col/3l/hl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

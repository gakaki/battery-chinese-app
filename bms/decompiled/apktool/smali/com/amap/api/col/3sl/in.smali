.class public final Lcom/amap/api/col/3sl/in;
.super Ljava/lang/Object;
.source "HttpsDecisionUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3sl/in$b;,
        Lcom/amap/api/col/3sl/in$a;
    }
.end annotation


# instance fields
.field private volatile a:Lcom/amap/api/col/3sl/in$b;

.field private b:Lcom/amap/api/col/3sl/kk;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Lcom/amap/api/col/3sl/in$b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/amap/api/col/3sl/in$b;-><init>(B)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/in;->a:Lcom/amap/api/col/3sl/in$b;

    .line 35
    new-instance v0, Lcom/amap/api/col/3sl/kk;

    const-string v1, "HttpsDecisionUtil"

    invoke-direct {v0, v1}, Lcom/amap/api/col/3sl/kk;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/in;->b:Lcom/amap/api/col/3sl/kk;

    return-void
.end method

.method public static a()Lcom/amap/api/col/3sl/in;
    .locals 1

    .line 26
    sget-object v0, Lcom/amap/api/col/3sl/in$a;->a:Lcom/amap/api/col/3sl/in;

    return-object v0
.end method

.method public static a(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 206
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "https"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 211
    :cond_0
    :try_start_0
    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v1

    .line 212
    invoke-virtual {v1, v0}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 213
    invoke-virtual {v1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    :goto_0
    return-object p0
.end method

.method public static b(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x1

    .line 1105
    invoke-static {p0, v0}, Lcom/amap/api/col/3sl/in;->b(Landroid/content/Context;Z)V

    return-void
.end method

.method private static b(Landroid/content/Context;Z)V
    .locals 1

    const-string v0, "open_common"

    .line 94
    invoke-static {p0, v0}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "a3"

    .line 95
    invoke-static {p0, v0, p1}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)V

    .line 96
    invoke-static {p0}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/SharedPreferences$Editor;)V

    return-void
.end method

.method private static c()Z
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x13

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public final a(Landroid/content/Context;)V
    .locals 4

    iget-object v0, p0, Lcom/amap/api/col/3sl/in;->a:Lcom/amap/api/col/3sl/in$b;

    if-nez v0, :cond_0

    .line 45
    new-instance v0, Lcom/amap/api/col/3sl/in$b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/amap/api/col/3sl/in$b;-><init>(B)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/in;->a:Lcom/amap/api/col/3sl/in$b;

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/in;->a:Lcom/amap/api/col/3sl/in$b;

    const-string v1, "a3"

    const/4 v2, 0x1

    const-string v3, "open_common"

    .line 1101
    invoke-static {p1, v3, v1, v2}, Lcom/amap/api/col/3sl/kk;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    .line 48
    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/in$b;->a(Z)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/in;->a:Lcom/amap/api/col/3sl/in$b;

    .line 49
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/in$b;->a(Landroid/content/Context;)V

    .line 50
    invoke-static {p1}, Lcom/amap/api/col/3sl/jj;->a(Landroid/content/Context;)Lcom/amap/api/col/3sl/jj;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/col/3sl/jj;->a()V

    return-void
.end method

.method final a(Landroid/content/Context;Z)V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/in;->a:Lcom/amap/api/col/3sl/in$b;

    if-nez v0, :cond_0

    .line 75
    new-instance v0, Lcom/amap/api/col/3sl/in$b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/amap/api/col/3sl/in$b;-><init>(B)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/in;->a:Lcom/amap/api/col/3sl/in$b;

    .line 79
    :cond_0
    invoke-static {p1, p2}, Lcom/amap/api/col/3sl/in;->b(Landroid/content/Context;Z)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/in;->a:Lcom/amap/api/col/3sl/in$b;

    .line 80
    invoke-virtual {p1, p2}, Lcom/amap/api/col/3sl/in$b;->a(Z)V

    return-void
.end method

.method public final a(Z)V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/in;->a:Lcom/amap/api/col/3sl/in$b;

    if-nez v0, :cond_0

    .line 63
    new-instance v0, Lcom/amap/api/col/3sl/in$b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/amap/api/col/3sl/in$b;-><init>(B)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/in;->a:Lcom/amap/api/col/3sl/in$b;

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/in;->a:Lcom/amap/api/col/3sl/in$b;

    .line 66
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/in$b;->b(Z)V

    return-void
.end method

.method public final b()Z
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/in;->a:Lcom/amap/api/col/3sl/in$b;

    if-nez v0, :cond_0

    .line 85
    new-instance v0, Lcom/amap/api/col/3sl/in$b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/amap/api/col/3sl/in$b;-><init>(B)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/in;->a:Lcom/amap/api/col/3sl/in$b;

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/in;->a:Lcom/amap/api/col/3sl/in$b;

    .line 88
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/in$b;->a()Z

    move-result v0

    return v0
.end method

.method public final b(Z)Z
    .locals 2

    .line 232
    invoke-static {}, Lcom/amap/api/col/3sl/in;->c()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    if-nez p1, :cond_2

    .line 237
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/in;->b()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    return v1

    :cond_2
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.class public final Lcom/amap/api/col/3l/iw;
.super Lcom/amap/api/col/3l/ja;
.source "FileNumUpdateStrategy.java"


# instance fields
.field private a:I

.field private b:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/amap/api/col/3l/ja;)V
    .locals 0

    .line 24
    invoke-direct {p0, p2}, Lcom/amap/api/col/3l/ja;-><init>(Lcom/amap/api/col/3l/ja;)V

    const/16 p2, 0x1e

    .line 25
    iput p2, p0, Lcom/amap/api/col/3l/iw;->a:I

    .line 26
    iput-object p1, p0, Lcom/amap/api/col/3l/iw;->b:Ljava/lang/String;

    return-void
.end method

.method private static a(Ljava/lang/String;)I
    .locals 3

    const/4 v0, 0x0

    .line 42
    :try_start_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 43
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_0

    return v0

    .line 46
    :cond_0
    invoke-virtual {v1}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    const-string v1, "fus"

    const-string v2, "gfn"

    .line 48
    invoke-static {p0, v1, v2}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return v0
.end method


# virtual methods
.method protected final c()Z
    .locals 2

    .line 32
    iget-object v0, p0, Lcom/amap/api/col/3l/iw;->b:Ljava/lang/String;

    invoke-static {v0}, Lcom/amap/api/col/3l/iw;->a(Ljava/lang/String;)I

    move-result v0

    iget v1, p0, Lcom/amap/api/col/3l/iw;->a:I

    if-ge v0, v1, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

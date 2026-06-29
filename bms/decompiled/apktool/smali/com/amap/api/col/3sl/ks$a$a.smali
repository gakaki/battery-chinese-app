.class final Lcom/amap/api/col/3sl/ks$a$a;
.super Ljava/io/FilterOutputStream;
.source "DiskLruCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3sl/ks$a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/ks$a;


# direct methods
.method private constructor <init>(Lcom/amap/api/col/3sl/ks$a;Ljava/io/OutputStream;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/ks$a$a;->a:Lcom/amap/api/col/3sl/ks$a;

    .line 937
    invoke-direct {p0, p2}, Ljava/io/FilterOutputStream;-><init>(Ljava/io/OutputStream;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/amap/api/col/3sl/ks$a;Ljava/io/OutputStream;B)V
    .locals 0

    .line 935
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3sl/ks$a$a;-><init>(Lcom/amap/api/col/3sl/ks$a;Ljava/io/OutputStream;)V

    return-void
.end method


# virtual methods
.method public final close()V
    .locals 1

    .line 961
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/ks$a$a;->out:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/ks$a$a;->a:Lcom/amap/api/col/3sl/ks$a;

    .line 963
    invoke-static {v0}, Lcom/amap/api/col/3sl/ks$a;->c(Lcom/amap/api/col/3sl/ks$a;)Z

    return-void
.end method

.method public final flush()V
    .locals 1

    .line 970
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/ks$a$a;->out:Ljava/io/OutputStream;

    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/ks$a$a;->a:Lcom/amap/api/col/3sl/ks$a;

    .line 972
    invoke-static {v0}, Lcom/amap/api/col/3sl/ks$a;->c(Lcom/amap/api/col/3sl/ks$a;)Z

    return-void
.end method

.method public final write(I)V
    .locals 1

    .line 943
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/ks$a$a;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/ks$a$a;->a:Lcom/amap/api/col/3sl/ks$a;

    .line 945
    invoke-static {p1}, Lcom/amap/api/col/3sl/ks$a;->c(Lcom/amap/api/col/3sl/ks$a;)Z

    return-void
.end method

.method public final write([BII)V
    .locals 1

    .line 952
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/ks$a$a;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/ks$a$a;->a:Lcom/amap/api/col/3sl/ks$a;

    .line 954
    invoke-static {p1}, Lcom/amap/api/col/3sl/ks$a;->c(Lcom/amap/api/col/3sl/ks$a;)Z

    return-void
.end method

.class public final Lcom/amap/api/col/s/dq$a;
.super Ljava/lang/Object;
.source "DiskLruCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/s/dq;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/s/dq$a$a;
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/s/dq;

.field private final b:Lcom/amap/api/col/s/dq$c;

.field private final c:[Z

.field private d:Z

.field private e:Z


# direct methods
.method private constructor <init>(Lcom/amap/api/col/s/dq;Lcom/amap/api/col/s/dq$c;)V
    .locals 0

    .line 811
    iput-object p1, p0, Lcom/amap/api/col/s/dq$a;->a:Lcom/amap/api/col/s/dq;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 812
    iput-object p2, p0, Lcom/amap/api/col/s/dq$a;->b:Lcom/amap/api/col/s/dq$c;

    .line 813
    invoke-static {p2}, Lcom/amap/api/col/s/dq$c;->e(Lcom/amap/api/col/s/dq$c;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    invoke-static {p1}, Lcom/amap/api/col/s/dq;->f(Lcom/amap/api/col/s/dq;)I

    move-result p1

    new-array p1, p1, [Z

    :goto_0
    iput-object p1, p0, Lcom/amap/api/col/s/dq$a;->c:[Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/amap/api/col/s/dq;Lcom/amap/api/col/s/dq$c;B)V
    .locals 0

    .line 805
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/s/dq$a;-><init>(Lcom/amap/api/col/s/dq;Lcom/amap/api/col/s/dq$c;)V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/s/dq$a;)Lcom/amap/api/col/s/dq$c;
    .locals 0

    .line 805
    iget-object p0, p0, Lcom/amap/api/col/s/dq$a;->b:Lcom/amap/api/col/s/dq$c;

    return-object p0
.end method

.method static synthetic b(Lcom/amap/api/col/s/dq$a;)[Z
    .locals 0

    .line 805
    iget-object p0, p0, Lcom/amap/api/col/s/dq$a;->c:[Z

    return-object p0
.end method

.method static synthetic c(Lcom/amap/api/col/s/dq$a;)Z
    .locals 1

    const/4 v0, 0x1

    .line 805
    iput-boolean v0, p0, Lcom/amap/api/col/s/dq$a;->d:Z

    return v0
.end method


# virtual methods
.method public final a()Ljava/io/OutputStream;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 853
    iget-object v0, p0, Lcom/amap/api/col/s/dq$a;->a:Lcom/amap/api/col/s/dq;

    invoke-static {v0}, Lcom/amap/api/col/s/dq;->f(Lcom/amap/api/col/s/dq;)I

    move-result v0

    if-lez v0, :cond_2

    .line 861
    iget-object v0, p0, Lcom/amap/api/col/s/dq$a;->a:Lcom/amap/api/col/s/dq;

    monitor-enter v0

    .line 862
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/s/dq$a;->b:Lcom/amap/api/col/s/dq$c;

    invoke-static {v1}, Lcom/amap/api/col/s/dq$c;->b(Lcom/amap/api/col/s/dq$c;)Lcom/amap/api/col/s/dq$a;

    move-result-object v1

    if-ne v1, p0, :cond_1

    .line 865
    iget-object v1, p0, Lcom/amap/api/col/s/dq$a;->b:Lcom/amap/api/col/s/dq$c;

    invoke-static {v1}, Lcom/amap/api/col/s/dq$c;->e(Lcom/amap/api/col/s/dq$c;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 866
    iget-object v1, p0, Lcom/amap/api/col/s/dq$a;->c:[Z

    const/4 v3, 0x1

    aput-boolean v3, v1, v2

    .line 868
    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/s/dq$a;->b:Lcom/amap/api/col/s/dq$c;

    invoke-virtual {v1, v2}, Lcom/amap/api/col/s/dq$c;->b(I)Ljava/io/File;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 871
    :try_start_1
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 874
    :catch_0
    :try_start_2
    iget-object v3, p0, Lcom/amap/api/col/s/dq$a;->a:Lcom/amap/api/col/s/dq;

    invoke-static {v3}, Lcom/amap/api/col/s/dq;->g(Lcom/amap/api/col/s/dq;)Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 879
    :try_start_3
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_3
    .catch Ljava/io/FileNotFoundException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 885
    :goto_0
    :try_start_4
    new-instance v1, Lcom/amap/api/col/s/dq$a$a;

    invoke-direct {v1, p0, v3, v2}, Lcom/amap/api/col/s/dq$a$a;-><init>(Lcom/amap/api/col/s/dq$a;Ljava/io/OutputStream;B)V

    monitor-exit v0

    return-object v1

    .line 882
    :catch_1
    invoke-static {}, Lcom/amap/api/col/s/dq;->d()Ljava/io/OutputStream;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 863
    :cond_1
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    throw v1

    :catchall_0
    move-exception v1

    .line 886
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v1

    .line 854
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Expected index 0 to be greater than 0 and less than the maximum value count of "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/amap/api/col/s/dq$a;->a:Lcom/amap/api/col/s/dq;

    .line 859
    invoke-static {v2}, Lcom/amap/api/col/s/dq;->f(Lcom/amap/api/col/s/dq;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final b()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 908
    iget-boolean v0, p0, Lcom/amap/api/col/s/dq$a;->d:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 909
    iget-object v0, p0, Lcom/amap/api/col/s/dq$a;->a:Lcom/amap/api/col/s/dq;

    const/4 v2, 0x0

    invoke-static {v0, p0, v2}, Lcom/amap/api/col/s/dq;->a(Lcom/amap/api/col/s/dq;Lcom/amap/api/col/s/dq$a;Z)V

    .line 911
    iget-object v0, p0, Lcom/amap/api/col/s/dq$a;->a:Lcom/amap/api/col/s/dq;

    iget-object v2, p0, Lcom/amap/api/col/s/dq$a;->b:Lcom/amap/api/col/s/dq$c;

    invoke-static {v2}, Lcom/amap/api/col/s/dq$c;->d(Lcom/amap/api/col/s/dq$c;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/col/s/dq;->c(Ljava/lang/String;)Z

    goto :goto_0

    .line 913
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/s/dq$a;->a:Lcom/amap/api/col/s/dq;

    invoke-static {v0, p0, v1}, Lcom/amap/api/col/s/dq;->a(Lcom/amap/api/col/s/dq;Lcom/amap/api/col/s/dq$a;Z)V

    .line 915
    :goto_0
    iput-boolean v1, p0, Lcom/amap/api/col/s/dq$a;->e:Z

    return-void
.end method

.method public final c()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 923
    iget-object v0, p0, Lcom/amap/api/col/s/dq$a;->a:Lcom/amap/api/col/s/dq;

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Lcom/amap/api/col/s/dq;->a(Lcom/amap/api/col/s/dq;Lcom/amap/api/col/s/dq$a;Z)V

    return-void
.end method

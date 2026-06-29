.class final Lcom/amap/api/col/3l/ia$f;
.super Ljava/lang/Object;
.source "HttpUrlUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/ia;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "f"
.end annotation


# instance fields
.field a:J

.field b:J

.field c:Lcom/amap/api/col/3l/ia$c;

.field d:Lcom/amap/api/col/3l/ia$a;

.field e:Lcom/amap/api/col/3l/ia$c;

.field f:Ljava/lang/String;

.field g:Ljava/net/URL;

.field final synthetic h:Lcom/amap/api/col/3l/ia;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3l/ia;)V
    .locals 2

    .line 1784
    iput-object p1, p0, Lcom/amap/api/col/3l/ia$f;->h:Lcom/amap/api/col/3l/ia;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 1785
    iput-wide v0, p0, Lcom/amap/api/col/3l/ia$f;->a:J

    .line 1786
    iput-wide v0, p0, Lcom/amap/api/col/3l/ia$f;->b:J

    .line 1787
    new-instance p1, Lcom/amap/api/col/3l/ia$c;

    invoke-direct {p1}, Lcom/amap/api/col/3l/ia$c;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3l/ia$f;->c:Lcom/amap/api/col/3l/ia$c;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 5

    .line 1864
    iget-object v0, p0, Lcom/amap/api/col/3l/ia$f;->c:Lcom/amap/api/col/3l/ia$c;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/amap/api/col/3l/ia$f;->b:J

    sub-long/2addr v1, v3

    iput-wide v1, v0, Lcom/amap/api/col/3l/ia$c;->h:J

    return-void
.end method

.method public final a(I)V
    .locals 5

    .line 1929
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "----errorcode-----"

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    invoke-static {}, Lcom/amap/api/col/3l/ia;->b()V

    .line 1931
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/ia$f;->c:Lcom/amap/api/col/3l/ia$c;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/amap/api/col/3l/ia$f;->a:J

    sub-long/2addr v1, v3

    iput-wide v1, v0, Lcom/amap/api/col/3l/ia$c;->f:J

    .line 1932
    iget-object v0, p0, Lcom/amap/api/col/3l/ia$f;->c:Lcom/amap/api/col/3l/ia$c;

    iput p1, v0, Lcom/amap/api/col/3l/ia$c;->m:I

    .line 1933
    iget-object p1, p0, Lcom/amap/api/col/3l/ia$f;->c:Lcom/amap/api/col/3l/ia$c;

    iget-object p1, p1, Lcom/amap/api/col/3l/ia$c;->b:Lcom/amap/api/col/3l/id$b;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/id$b;->e()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 1935
    iget-object p1, p0, Lcom/amap/api/col/3l/ia$f;->c:Lcom/amap/api/col/3l/ia$c;

    iget-object p1, p1, Lcom/amap/api/col/3l/ia$c;->e:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/amap/api/col/3l/fk;->a(ZLjava/lang/String;)V

    .line 1937
    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3l/ia$f;->h:Lcom/amap/api/col/3l/ia;

    iget-object v1, p0, Lcom/amap/api/col/3l/ia$f;->c:Lcom/amap/api/col/3l/ia$c;

    iget-object v1, v1, Lcom/amap/api/col/3l/ia$c;->e:Ljava/lang/String;

    invoke-static {p1, v1}, Lcom/amap/api/col/3l/ia;->a(Lcom/amap/api/col/3l/ia;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 1940
    iget-object v1, p0, Lcom/amap/api/col/3l/ia$f;->h:Lcom/amap/api/col/3l/ia;

    invoke-static {v1}, Lcom/amap/api/col/3l/ia;->b(Lcom/amap/api/col/3l/ia;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/amap/api/col/3l/ia$f;->h:Lcom/amap/api/col/3l/ia;

    invoke-static {v1}, Lcom/amap/api/col/3l/ia;->a(Lcom/amap/api/col/3l/ia;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/amap/api/col/3l/ia$f;->c:Lcom/amap/api/col/3l/ia$c;

    iget-object v1, v1, Lcom/amap/api/col/3l/ia$c;->b:Lcom/amap/api/col/3l/id$b;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/id$b;->b()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1942
    invoke-static {}, Lcom/amap/api/col/3l/fk;->d()V

    .line 1944
    :cond_1
    iget-object v1, p0, Lcom/amap/api/col/3l/ia$f;->c:Lcom/amap/api/col/3l/ia$c;

    iget-object v1, v1, Lcom/amap/api/col/3l/ia$c;->b:Lcom/amap/api/col/3l/id$b;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/id$b;->c()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1945
    iget-object v1, p0, Lcom/amap/api/col/3l/ia$f;->c:Lcom/amap/api/col/3l/ia$c;

    iget-object v1, v1, Lcom/amap/api/col/3l/ia$c;->b:Lcom/amap/api/col/3l/id$b;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/id$b;->c()Z

    move-result v1

    iget-object v2, p0, Lcom/amap/api/col/3l/ia$f;->c:Lcom/amap/api/col/3l/ia$c;

    iget-object v2, v2, Lcom/amap/api/col/3l/ia$c;->e:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/fk;->a(ZLjava/lang/String;)V

    .line 1948
    :cond_2
    iget-object v1, p0, Lcom/amap/api/col/3l/ia$f;->e:Lcom/amap/api/col/3l/ia$c;

    invoke-static {v1}, Lcom/amap/api/col/3l/fk;->c(Lcom/amap/api/col/3l/ia$c;)V

    .line 1949
    iget-object v1, p0, Lcom/amap/api/col/3l/ia$f;->d:Lcom/amap/api/col/3l/ia$a;

    invoke-static {v0, v1}, Lcom/amap/api/col/3l/fk;->a(ZLcom/amap/api/col/3l/ia$a;)V

    .line 1950
    iget-object v0, p0, Lcom/amap/api/col/3l/ia$f;->c:Lcom/amap/api/col/3l/ia$c;

    invoke-static {v0}, Lcom/amap/api/col/3l/fk;->b(Lcom/amap/api/col/3l/ia$c;)V

    .line 1952
    :cond_3
    iget-object v0, p0, Lcom/amap/api/col/3l/ia$f;->g:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/amap/api/col/3l/ia$f;->c:Lcom/amap/api/col/3l/ia$c;

    iget-object v1, v1, Lcom/amap/api/col/3l/ia$c;->b:Lcom/amap/api/col/3l/id$b;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/id$b;->c()Z

    move-result v1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, p1}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;ZZZ)V

    .line 1953
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "!!!error-"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/amap/api/col/3l/ia$f;->c:Lcom/amap/api/col/3l/ia$c;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/ia$c;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/amap/api/col/3l/ia;->b()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public final a(J)V
    .locals 2

    .line 1965
    new-instance v0, Ljava/text/DecimalFormat;

    const-string v1, "0.00"

    invoke-direct {v0, v1}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    .line 1966
    iget-object v1, p0, Lcom/amap/api/col/3l/ia$f;->c:Lcom/amap/api/col/3l/ia$c;

    long-to-float p1, p1

    const/high16 p2, 0x44800000    # 1024.0f

    div-float/2addr p1, p2

    float-to-double p1, p1

    invoke-virtual {v0, p1, p2}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v1, Lcom/amap/api/col/3l/ia$c;->l:Ljava/lang/String;

    return-void
.end method

.method public final a(Lcom/amap/api/col/3l/id;Ljava/net/URL;)V
    .locals 3

    .line 1795
    iput-object p2, p0, Lcom/amap/api/col/3l/ia$f;->g:Ljava/net/URL;

    .line 1796
    iget-object v0, p0, Lcom/amap/api/col/3l/ia$f;->c:Lcom/amap/api/col/3l/ia$c;

    invoke-virtual {p2}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/col/3l/ia$c;->d:Ljava/lang/String;

    .line 1797
    iget-object v0, p0, Lcom/amap/api/col/3l/ia$f;->c:Lcom/amap/api/col/3l/ia$c;

    invoke-virtual {p2}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object p2

    iput-object p2, v0, Lcom/amap/api/col/3l/ia$c;->e:Ljava/lang/String;

    .line 1798
    iget-object p2, p0, Lcom/amap/api/col/3l/ia$f;->h:Lcom/amap/api/col/3l/ia;

    invoke-static {p2}, Lcom/amap/api/col/3l/ia;->a(Lcom/amap/api/col/3l/ia;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_0

    invoke-virtual {p1}, Lcom/amap/api/col/3l/id;->getDegradeType()Lcom/amap/api/col/3l/id$b;

    move-result-object p2

    invoke-virtual {p2}, Lcom/amap/api/col/3l/id$b;->b()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 1800
    iget-object p2, p0, Lcom/amap/api/col/3l/ia$f;->c:Lcom/amap/api/col/3l/ia$c;

    iget-object v0, p2, Lcom/amap/api/col/3l/ia$c;->e:Ljava/lang/String;

    const-string v1, ""

    const-string v2, "["

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "]"

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p2, Lcom/amap/api/col/3l/ia$c;->c:Ljava/lang/String;

    .line 1801
    iget-object p2, p0, Lcom/amap/api/col/3l/ia$f;->c:Lcom/amap/api/col/3l/ia$c;

    iget-object v0, p0, Lcom/amap/api/col/3l/ia$f;->h:Lcom/amap/api/col/3l/ia;

    invoke-static {v0}, Lcom/amap/api/col/3l/ia;->a(Lcom/amap/api/col/3l/ia;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p2, Lcom/amap/api/col/3l/ia$c;->e:Ljava/lang/String;

    .line 1803
    :cond_0
    invoke-virtual {p1}, Lcom/amap/api/col/3l/id;->getDegradeType()Lcom/amap/api/col/3l/id$b;

    move-result-object p2

    invoke-virtual {p2}, Lcom/amap/api/col/3l/id$b;->b()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 1805
    iget-object p2, p0, Lcom/amap/api/col/3l/ia$f;->c:Lcom/amap/api/col/3l/ia$c;

    iget-object p2, p2, Lcom/amap/api/col/3l/ia$c;->e:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/amap/api/col/3l/id;->setNon_degrade_final_Host(Ljava/lang/String;)V

    .line 1807
    :cond_1
    invoke-virtual {p1}, Lcom/amap/api/col/3l/id;->getDegradeType()Lcom/amap/api/col/3l/id$b;

    move-result-object p2

    invoke-virtual {p2}, Lcom/amap/api/col/3l/id$b;->d()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 1809
    invoke-virtual {p1}, Lcom/amap/api/col/3l/id;->getNon_degrade_final_Host()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/ia$f;->f:Ljava/lang/String;

    :cond_2
    return-void
.end method

.method public final a(Lcom/amap/api/col/3l/ie;)V
    .locals 7

    .line 1895
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/ia$f;->c:Lcom/amap/api/col/3l/ia$c;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/amap/api/col/3l/ia$f;->a:J

    sub-long/2addr v1, v3

    iput-wide v1, v0, Lcom/amap/api/col/3l/ia$c;->f:J

    if-eqz p1, :cond_0

    .line 1897
    iget-object v0, p0, Lcom/amap/api/col/3l/ia$f;->c:Lcom/amap/api/col/3l/ia$c;

    iget-object v0, v0, Lcom/amap/api/col/3l/ia$c;->b:Lcom/amap/api/col/3l/id$b;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/id$b;->c()Z

    move-result v0

    iput-boolean v0, p1, Lcom/amap/api/col/3l/ie;->f:Z

    .line 1899
    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3l/ia$f;->c:Lcom/amap/api/col/3l/ia$c;

    iget-object p1, p1, Lcom/amap/api/col/3l/ia$c;->b:Lcom/amap/api/col/3l/id$b;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/id$b;->b()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/amap/api/col/3l/ia$f;->c:Lcom/amap/api/col/3l/ia$c;

    iget-wide v1, p1, Lcom/amap/api/col/3l/ia$c;->f:J

    const-wide/16 v3, 0x2710

    cmp-long p1, v1, v3

    if-lez p1, :cond_1

    .line 1900
    iget-object p1, p0, Lcom/amap/api/col/3l/ia$f;->c:Lcom/amap/api/col/3l/ia$c;

    iget-object p1, p1, Lcom/amap/api/col/3l/ia$c;->e:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/amap/api/col/3l/fk;->a(ZLjava/lang/String;)V

    .line 1902
    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3l/ia$f;->c:Lcom/amap/api/col/3l/ia$c;

    iget-object p1, p1, Lcom/amap/api/col/3l/ia$c;->b:Lcom/amap/api/col/3l/id$b;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/id$b;->d()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1903
    iget-object p1, p0, Lcom/amap/api/col/3l/ia$f;->f:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/amap/api/col/3l/fk;->a(ZLjava/lang/String;)V

    .line 1906
    :cond_2
    iget-object p1, p0, Lcom/amap/api/col/3l/ia$f;->h:Lcom/amap/api/col/3l/ia;

    iget-object v1, p0, Lcom/amap/api/col/3l/ia$f;->c:Lcom/amap/api/col/3l/ia$c;

    iget-object v1, v1, Lcom/amap/api/col/3l/ia$c;->e:Ljava/lang/String;

    invoke-static {p1, v1}, Lcom/amap/api/col/3l/ia;->a(Lcom/amap/api/col/3l/ia;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 1909
    iget-object v1, p0, Lcom/amap/api/col/3l/ia$f;->c:Lcom/amap/api/col/3l/ia$c;

    invoke-static {v1}, Lcom/amap/api/col/3l/fk;->c(Lcom/amap/api/col/3l/ia$c;)V

    .line 1910
    iget-object v1, p0, Lcom/amap/api/col/3l/ia$f;->d:Lcom/amap/api/col/3l/ia$a;

    const/4 v2, 0x1

    invoke-static {v2, v1}, Lcom/amap/api/col/3l/fk;->a(ZLcom/amap/api/col/3l/ia$a;)V

    .line 1911
    iget-object v1, p0, Lcom/amap/api/col/3l/ia$f;->c:Lcom/amap/api/col/3l/ia$c;

    iget-wide v3, v1, Lcom/amap/api/col/3l/ia$c;->f:J

    sget v1, Lcom/amap/api/col/3l/fk;->e:I

    int-to-long v5, v1

    cmp-long v1, v3, v5

    if-lez v1, :cond_3

    .line 1912
    iget-object v1, p0, Lcom/amap/api/col/3l/ia$f;->c:Lcom/amap/api/col/3l/ia$c;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/ia$c;->a()Lcom/amap/api/col/3l/ia$c;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 1914
    iput v2, v1, Lcom/amap/api/col/3l/ia$c;->m:I

    .line 1915
    invoke-static {v1}, Lcom/amap/api/col/3l/fk;->b(Lcom/amap/api/col/3l/ia$c;)V

    .line 1916
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "!!!finish&error-"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/amap/api/col/3l/ia$c;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/amap/api/col/3l/ia;->b()V

    .line 1921
    :cond_3
    iget-object v1, p0, Lcom/amap/api/col/3l/ia$f;->g:Ljava/net/URL;

    invoke-virtual {v1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3l/ia$f;->c:Lcom/amap/api/col/3l/ia$c;

    iget-object v2, v2, Lcom/amap/api/col/3l/ia$c;->b:Lcom/amap/api/col/3l/id$b;

    invoke-virtual {v2}, Lcom/amap/api/col/3l/id$b;->c()Z

    move-result v2

    invoke-static {v1, v2, v0, p1}, Lcom/amap/api/col/3l/fk;->a(Ljava/lang/String;ZZZ)V

    .line 1922
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "!!!finish-"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/amap/api/col/3l/ia$f;->c:Lcom/amap/api/col/3l/ia$c;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/ia$c;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/amap/api/col/3l/ia;->b()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public final b()V
    .locals 5

    .line 1874
    iget-object v0, p0, Lcom/amap/api/col/3l/ia$f;->c:Lcom/amap/api/col/3l/ia$c;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/amap/api/col/3l/ia$f;->b:J

    sub-long/2addr v1, v3

    iput-wide v1, v0, Lcom/amap/api/col/3l/ia$c;->i:J

    return-void
.end method

.method public final b(I)V
    .locals 1

    .line 1960
    iget-object v0, p0, Lcom/amap/api/col/3l/ia$f;->c:Lcom/amap/api/col/3l/ia$c;

    iput p1, v0, Lcom/amap/api/col/3l/ia$c;->n:I

    return-void
.end method

.method public final c()V
    .locals 5

    .line 1884
    iget-object v0, p0, Lcom/amap/api/col/3l/ia$f;->c:Lcom/amap/api/col/3l/ia$c;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/amap/api/col/3l/ia$f;->b:J

    sub-long/2addr v1, v3

    iput-wide v1, v0, Lcom/amap/api/col/3l/ia$c;->j:J

    return-void
.end method

.method public final d()V
    .locals 6

    .line 1972
    iget-object v0, p0, Lcom/amap/api/col/3l/ia$f;->c:Lcom/amap/api/col/3l/ia$c;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/ia$c;->a()Lcom/amap/api/col/3l/ia$c;

    move-result-object v0

    .line 1973
    iget-object v1, p0, Lcom/amap/api/col/3l/ia$f;->c:Lcom/amap/api/col/3l/ia$c;

    iget-wide v1, v1, Lcom/amap/api/col/3l/ia$c;->f:J

    sget v3, Lcom/amap/api/col/3l/fk;->e:I

    int-to-long v3, v3

    cmp-long v5, v1, v3

    if-lez v5, :cond_0

    const/4 v1, 0x1

    .line 1974
    iput v1, v0, Lcom/amap/api/col/3l/ia$c;->m:I

    .line 1976
    :cond_0
    invoke-static {v0}, Lcom/amap/api/col/3l/fk;->a(Lcom/amap/api/col/3l/ia$c;)V

    return-void
.end method

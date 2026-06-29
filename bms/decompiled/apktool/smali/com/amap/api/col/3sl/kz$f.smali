.class final Lcom/amap/api/col/3sl/kz$f;
.super Ljava/lang/Object;
.source "HttpUrlUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3sl/kz;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "f"
.end annotation


# instance fields
.field a:J

.field b:J

.field c:Lcom/amap/api/col/3sl/kz$c;

.field d:Lcom/amap/api/col/3sl/kz$a;

.field e:Lcom/amap/api/col/3sl/kz$c;

.field f:Ljava/lang/String;

.field g:Ljava/net/URL;

.field final synthetic h:Lcom/amap/api/col/3sl/kz;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/kz;)V
    .locals 2

    iput-object p1, p0, Lcom/amap/api/col/3sl/kz$f;->h:Lcom/amap/api/col/3sl/kz;

    .line 1850
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/amap/api/col/3sl/kz$f;->a:J

    iput-wide v0, p0, Lcom/amap/api/col/3sl/kz$f;->b:J

    .line 1853
    new-instance p1, Lcom/amap/api/col/3sl/kz$c;

    invoke-direct {p1}, Lcom/amap/api/col/3sl/kz$c;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 5

    iget-object v0, p0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    .line 1930
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/amap/api/col/3sl/kz$f;->b:J

    sub-long/2addr v1, v3

    iput-wide v1, v0, Lcom/amap/api/col/3sl/kz$c;->h:J

    return-void
.end method

.method public final a(I)V
    .locals 5

    const-string v0, "----errorcode-----"

    .line 1995
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    invoke-static {}, Lcom/amap/api/col/3sl/kz;->b()V

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    .line 1997
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/amap/api/col/3sl/kz$f;->a:J

    sub-long/2addr v1, v3

    iput-wide v1, v0, Lcom/amap/api/col/3sl/kz$c;->f:J

    iget-object v0, p0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    .line 1998
    iput p1, v0, Lcom/amap/api/col/3sl/kz$c;->m:I

    iget-object p1, p0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    .line 1999
    iget-object p1, p1, Lcom/amap/api/col/3sl/kz$c;->b:Lcom/amap/api/col/3sl/lc$b;

    invoke-virtual {p1}, Lcom/amap/api/col/3sl/lc$b;->e()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    .line 2001
    iget-object p1, p1, Lcom/amap/api/col/3sl/kz$c;->e:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/amap/api/col/3sl/ii;->a(ZLjava/lang/String;)V

    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/kz$f;->h:Lcom/amap/api/col/3sl/kz;

    iget-object v1, p0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    .line 2003
    iget-object v1, v1, Lcom/amap/api/col/3sl/kz$c;->e:Ljava/lang/String;

    invoke-static {p1, v1}, Lcom/amap/api/col/3sl/kz;->a(Lcom/amap/api/col/3sl/kz;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object v1, p0, Lcom/amap/api/col/3sl/kz$f;->h:Lcom/amap/api/col/3sl/kz;

    .line 2006
    invoke-static {v1}, Lcom/amap/api/col/3sl/kz;->b(Lcom/amap/api/col/3sl/kz;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/amap/api/col/3sl/kz$f;->h:Lcom/amap/api/col/3sl/kz;

    invoke-static {v1}, Lcom/amap/api/col/3sl/kz;->a(Lcom/amap/api/col/3sl/kz;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    iget-object v1, v1, Lcom/amap/api/col/3sl/kz$c;->b:Lcom/amap/api/col/3sl/lc$b;

    invoke-virtual {v1}, Lcom/amap/api/col/3sl/lc$b;->b()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 2008
    invoke-static {}, Lcom/amap/api/col/3sl/ii;->d()V

    :cond_1
    iget-object v1, p0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    .line 2010
    iget-object v1, v1, Lcom/amap/api/col/3sl/kz$c;->b:Lcom/amap/api/col/3sl/lc$b;

    invoke-virtual {v1}, Lcom/amap/api/col/3sl/lc$b;->c()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    .line 2011
    iget-object v1, v1, Lcom/amap/api/col/3sl/kz$c;->b:Lcom/amap/api/col/3sl/lc$b;

    invoke-virtual {v1}, Lcom/amap/api/col/3sl/lc$b;->c()Z

    move-result v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    iget-object v2, v2, Lcom/amap/api/col/3sl/kz$c;->e:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/ii;->a(ZLjava/lang/String;)V

    :cond_2
    iget-object v1, p0, Lcom/amap/api/col/3sl/kz$f;->e:Lcom/amap/api/col/3sl/kz$c;

    .line 2014
    invoke-static {v1}, Lcom/amap/api/col/3sl/ii;->c(Lcom/amap/api/col/3sl/kz$c;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/kz$f;->d:Lcom/amap/api/col/3sl/kz$a;

    .line 2015
    invoke-static {v0, v1}, Lcom/amap/api/col/3sl/ii;->a(ZLcom/amap/api/col/3sl/kz$a;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    .line 2016
    invoke-static {v0}, Lcom/amap/api/col/3sl/ii;->b(Lcom/amap/api/col/3sl/kz$c;)V

    :cond_3
    iget-object v0, p0, Lcom/amap/api/col/3sl/kz$f;->g:Ljava/net/URL;

    .line 2018
    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    iget-object v1, v1, Lcom/amap/api/col/3sl/kz$c;->b:Lcom/amap/api/col/3sl/lc$b;

    invoke-virtual {v1}, Lcom/amap/api/col/3sl/lc$b;->c()Z

    move-result v1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, p1}, Lcom/amap/api/col/3sl/ii;->a(Ljava/lang/String;ZZZ)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    .line 2019
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/kz$c;->toString()Ljava/lang/String;

    invoke-static {}, Lcom/amap/api/col/3sl/kz;->b()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public final a(J)V
    .locals 2

    .line 2031
    new-instance v0, Ljava/text/DecimalFormat;

    const-string v1, "0.00"

    invoke-direct {v0, v1}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    long-to-float p1, p1

    const/high16 p2, 0x44800000    # 1024.0f

    div-float/2addr p1, p2

    float-to-double p1, p1

    .line 2032
    invoke-virtual {v0, p1, p2}, Ljava/text/DecimalFormat;->format(D)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v1, Lcom/amap/api/col/3sl/kz$c;->l:Ljava/lang/String;

    return-void
.end method

.method public final a(Lcom/amap/api/col/3sl/lc;Ljava/net/URL;)V
    .locals 3

    iput-object p2, p0, Lcom/amap/api/col/3sl/kz$f;->g:Ljava/net/URL;

    iget-object v0, p0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    .line 1862
    invoke-virtual {p2}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/col/3sl/kz$c;->d:Ljava/lang/String;

    iget-object v0, p0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    .line 1863
    invoke-virtual {p2}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object p2

    iput-object p2, v0, Lcom/amap/api/col/3sl/kz$c;->e:Ljava/lang/String;

    iget-object p2, p0, Lcom/amap/api/col/3sl/kz$f;->h:Lcom/amap/api/col/3sl/kz;

    .line 1864
    invoke-static {p2}, Lcom/amap/api/col/3sl/kz;->a(Lcom/amap/api/col/3sl/kz;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_0

    invoke-virtual {p1}, Lcom/amap/api/col/3sl/lc;->getDegradeType()Lcom/amap/api/col/3sl/lc$b;

    move-result-object p2

    invoke-virtual {p2}, Lcom/amap/api/col/3sl/lc$b;->b()Z

    move-result p2

    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    .line 1866
    iget-object v0, p2, Lcom/amap/api/col/3sl/kz$c;->e:Ljava/lang/String;

    const-string v1, "["

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p2, Lcom/amap/api/col/3sl/kz$c;->c:Ljava/lang/String;

    iget-object p2, p0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    iget-object v0, p0, Lcom/amap/api/col/3sl/kz$f;->h:Lcom/amap/api/col/3sl/kz;

    .line 1867
    invoke-static {v0}, Lcom/amap/api/col/3sl/kz;->a(Lcom/amap/api/col/3sl/kz;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p2, Lcom/amap/api/col/3sl/kz$c;->e:Ljava/lang/String;

    .line 1869
    :cond_0
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/lc;->getDegradeType()Lcom/amap/api/col/3sl/lc$b;

    move-result-object p2

    invoke-virtual {p2}, Lcom/amap/api/col/3sl/lc$b;->b()Z

    move-result p2

    if-eqz p2, :cond_1

    iget-object p2, p0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    .line 1871
    iget-object p2, p2, Lcom/amap/api/col/3sl/kz$c;->e:Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/amap/api/col/3sl/lc;->setNon_degrade_final_Host(Ljava/lang/String;)V

    .line 1873
    :cond_1
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/lc;->getDegradeType()Lcom/amap/api/col/3sl/lc$b;

    move-result-object p2

    invoke-virtual {p2}, Lcom/amap/api/col/3sl/lc$b;->d()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 1875
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/lc;->getNon_degrade_final_Host()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/kz$f;->f:Ljava/lang/String;

    :cond_2
    return-void
.end method

.method public final a(Lcom/amap/api/col/3sl/ld;)V
    .locals 7

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    .line 1961
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/amap/api/col/3sl/kz$f;->a:J

    sub-long/2addr v1, v3

    iput-wide v1, v0, Lcom/amap/api/col/3sl/kz$c;->f:J

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    .line 1963
    iget-object v0, v0, Lcom/amap/api/col/3sl/kz$c;->b:Lcom/amap/api/col/3sl/lc$b;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/lc$b;->c()Z

    move-result v0

    iput-boolean v0, p1, Lcom/amap/api/col/3sl/ld;->f:Z

    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    .line 1965
    iget-object p1, p1, Lcom/amap/api/col/3sl/kz$c;->b:Lcom/amap/api/col/3sl/lc$b;

    invoke-virtual {p1}, Lcom/amap/api/col/3sl/lc$b;->b()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    iget-wide v1, p1, Lcom/amap/api/col/3sl/kz$c;->f:J

    const-wide/16 v3, 0x2710

    cmp-long p1, v1, v3

    if-lez p1, :cond_1

    iget-object p1, p0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    .line 1966
    iget-object p1, p1, Lcom/amap/api/col/3sl/kz$c;->e:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/amap/api/col/3sl/ii;->a(ZLjava/lang/String;)V

    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    .line 1968
    iget-object p1, p1, Lcom/amap/api/col/3sl/kz$c;->b:Lcom/amap/api/col/3sl/lc$b;

    invoke-virtual {p1}, Lcom/amap/api/col/3sl/lc$b;->d()Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/amap/api/col/3sl/kz$f;->f:Ljava/lang/String;

    .line 1969
    invoke-static {v0, p1}, Lcom/amap/api/col/3sl/ii;->a(ZLjava/lang/String;)V

    :cond_2
    iget-object p1, p0, Lcom/amap/api/col/3sl/kz$f;->h:Lcom/amap/api/col/3sl/kz;

    iget-object v1, p0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    .line 1972
    iget-object v1, v1, Lcom/amap/api/col/3sl/kz$c;->e:Ljava/lang/String;

    invoke-static {p1, v1}, Lcom/amap/api/col/3sl/kz;->a(Lcom/amap/api/col/3sl/kz;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object v1, p0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    .line 1975
    invoke-static {v1}, Lcom/amap/api/col/3sl/ii;->c(Lcom/amap/api/col/3sl/kz$c;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/kz$f;->d:Lcom/amap/api/col/3sl/kz$a;

    const/4 v2, 0x1

    .line 1976
    invoke-static {v2, v1}, Lcom/amap/api/col/3sl/ii;->a(ZLcom/amap/api/col/3sl/kz$a;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    .line 1977
    iget-wide v3, v1, Lcom/amap/api/col/3sl/kz$c;->f:J

    sget v1, Lcom/amap/api/col/3sl/ii;->e:I

    int-to-long v5, v1

    cmp-long v1, v3, v5

    if-lez v1, :cond_3

    iget-object v1, p0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    .line 1978
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/kz$c;->a()Lcom/amap/api/col/3sl/kz$c;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 1980
    iput v2, v1, Lcom/amap/api/col/3sl/kz$c;->m:I

    .line 1981
    invoke-static {v1}, Lcom/amap/api/col/3sl/ii;->b(Lcom/amap/api/col/3sl/kz$c;)V

    .line 1982
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/kz$c;->toString()Ljava/lang/String;

    invoke-static {}, Lcom/amap/api/col/3sl/kz;->b()V

    :cond_3
    iget-object v1, p0, Lcom/amap/api/col/3sl/kz$f;->g:Ljava/net/URL;

    .line 1987
    invoke-virtual {v1}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    iget-object v2, v2, Lcom/amap/api/col/3sl/kz$c;->b:Lcom/amap/api/col/3sl/lc$b;

    invoke-virtual {v2}, Lcom/amap/api/col/3sl/lc$b;->c()Z

    move-result v2

    invoke-static {v1, v2, v0, p1}, Lcom/amap/api/col/3sl/ii;->a(Ljava/lang/String;ZZZ)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    .line 1988
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/kz$c;->toString()Ljava/lang/String;

    invoke-static {}, Lcom/amap/api/col/3sl/kz;->b()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public final b()V
    .locals 5

    iget-object v0, p0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    .line 1940
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/amap/api/col/3sl/kz$f;->b:J

    sub-long/2addr v1, v3

    iput-wide v1, v0, Lcom/amap/api/col/3sl/kz$c;->i:J

    return-void
.end method

.method public final b(I)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    .line 2026
    iput p1, v0, Lcom/amap/api/col/3sl/kz$c;->n:I

    return-void
.end method

.method public final c()V
    .locals 5

    iget-object v0, p0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    .line 1950
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/amap/api/col/3sl/kz$f;->b:J

    sub-long/2addr v1, v3

    iput-wide v1, v0, Lcom/amap/api/col/3sl/kz$c;->j:J

    return-void
.end method

.method public final d()V
    .locals 6

    iget-object v0, p0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    .line 2038
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/kz$c;->a()Lcom/amap/api/col/3sl/kz$c;

    move-result-object v0

    iget-object v1, p0, Lcom/amap/api/col/3sl/kz$f;->c:Lcom/amap/api/col/3sl/kz$c;

    .line 2039
    iget-wide v1, v1, Lcom/amap/api/col/3sl/kz$c;->f:J

    sget v3, Lcom/amap/api/col/3sl/ii;->e:I

    int-to-long v3, v3

    cmp-long v5, v1, v3

    if-lez v5, :cond_0

    const/4 v1, 0x1

    .line 2040
    iput v1, v0, Lcom/amap/api/col/3sl/kz$c;->m:I

    .line 2042
    :cond_0
    invoke-static {v0}, Lcom/amap/api/col/3sl/ii;->a(Lcom/amap/api/col/3sl/kz$c;)V

    return-void
.end method

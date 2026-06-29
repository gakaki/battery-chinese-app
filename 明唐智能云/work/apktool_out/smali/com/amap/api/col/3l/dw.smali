.class public final Lcom/amap/api/col/3l/dw;
.super Ljava/lang/Object;
.source "ThreadUtilPoolFactory.java"


# direct methods
.method public static a(ILjava/util/concurrent/BlockingQueue;Ljava/lang/String;)Lcom/amap/api/col/3l/jd;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/concurrent/BlockingQueue<",
            "Ljava/lang/Runnable;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lcom/amap/api/col/3l/jd;"
        }
    .end annotation

    .line 21
    new-instance v0, Lcom/amap/api/col/3l/jc$a;

    invoke-direct {v0}, Lcom/amap/api/col/3l/jc$a;-><init>()V

    .line 22
    invoke-virtual {v0}, Lcom/amap/api/col/3l/jc$a;->a()Lcom/amap/api/col/3l/jc$a;

    move-result-object v0

    .line 23
    invoke-virtual {v0, p0}, Lcom/amap/api/col/3l/jc$a;->a(I)Lcom/amap/api/col/3l/jc$a;

    move-result-object p0

    .line 24
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3l/jc$a;->a(Ljava/util/concurrent/BlockingQueue;)Lcom/amap/api/col/3l/jc$a;

    move-result-object p0

    .line 25
    invoke-virtual {p0, p2}, Lcom/amap/api/col/3l/jc$a;->a(Ljava/lang/String;)Lcom/amap/api/col/3l/jc$a;

    move-result-object p0

    .line 26
    invoke-virtual {p0}, Lcom/amap/api/col/3l/jc$a;->b()Lcom/amap/api/col/3l/jc;

    move-result-object p0

    .line 21
    invoke-static {p0}, Lcom/amap/api/col/3l/jd;->a(Lcom/amap/api/col/3l/jc;)Lcom/amap/api/col/3l/jd;

    move-result-object p0

    return-object p0
.end method

.method public static a(Ljava/lang/String;)Lcom/amap/api/col/3l/jd;
    .locals 1

    .line 15
    new-instance v0, Lcom/amap/api/col/3l/jc$a;

    invoke-direct {v0}, Lcom/amap/api/col/3l/jc$a;-><init>()V

    .line 16
    invoke-virtual {v0, p0}, Lcom/amap/api/col/3l/jc$a;->a(Ljava/lang/String;)Lcom/amap/api/col/3l/jc$a;

    move-result-object p0

    .line 17
    invoke-virtual {p0}, Lcom/amap/api/col/3l/jc$a;->b()Lcom/amap/api/col/3l/jc;

    move-result-object p0

    .line 15
    invoke-static {p0}, Lcom/amap/api/col/3l/jd;->a(Lcom/amap/api/col/3l/jc;)Lcom/amap/api/col/3l/jd;

    move-result-object p0

    return-object p0
.end method

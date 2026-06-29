.class public final Lcom/amap/api/col/3sl/ec;
.super Ljava/lang/Object;
.source "NormalStratege.java"

# interfaces
.implements Lcom/amap/api/col/3sl/eb;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    .line 19
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/3sl/dy;->a()Lcom/amap/api/col/3sl/it;

    move-result-object v0

    invoke-static {v0}, Lcom/amap/api/col/3sl/je;->a(Lcom/amap/api/col/3sl/it;)Lcom/amap/api/col/3sl/je;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/je;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public final a(ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    if-nez p1, :cond_0

    .line 11
    invoke-static {}, Lcom/amap/api/col/3sl/dy;->a()Lcom/amap/api/col/3sl/it;

    move-result-object p1

    invoke-static {p1}, Lcom/amap/api/col/3sl/je;->a(Lcom/amap/api/col/3sl/it;)Lcom/amap/api/col/3sl/je;

    move-result-object p1

    invoke-static {p2, p3}, Lcom/amap/api/col/3sl/jd;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/amap/api/col/3sl/jd;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/amap/api/col/3sl/je;->a(Lcom/amap/api/col/3sl/jd;)V

    return-void

    .line 13
    :cond_0
    invoke-static {}, Lcom/amap/api/col/3sl/dy;->a()Lcom/amap/api/col/3sl/it;

    move-result-object p1

    invoke-static {p1}, Lcom/amap/api/col/3sl/je;->a(Lcom/amap/api/col/3sl/it;)Lcom/amap/api/col/3sl/je;

    move-result-object p1

    invoke-static {p2, p3}, Lcom/amap/api/col/3sl/jd;->b(Ljava/lang/String;Ljava/lang/String;)Lcom/amap/api/col/3sl/jd;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/amap/api/col/3sl/je;->a(Lcom/amap/api/col/3sl/jd;)V

    return-void
.end method

.class public final Lcom/amap/api/col/3sl/lr;
.super Lcom/amap/api/col/3sl/lu;
.source "LogJsonDataStrategy.java"


# instance fields
.field private a:Ljava/lang/StringBuilder;

.field private b:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Lcom/amap/api/col/3sl/lu;-><init>()V

    .line 11
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/lr;->a:Ljava/lang/StringBuilder;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/lr;->b:Z

    return-void
.end method

.method public constructor <init>(Lcom/amap/api/col/3sl/lu;)V
    .locals 0

    .line 21
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/lu;-><init>(Lcom/amap/api/col/3sl/lu;)V

    .line 11
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3sl/lr;->a:Ljava/lang/StringBuilder;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/lr;->b:Z

    return-void
.end method


# virtual methods
.method protected final a([B)[B
    .locals 3

    iget-object p1, p0, Lcom/amap/api/col/3sl/lr;->a:Ljava/lang/StringBuilder;

    .line 28
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/amap/api/col/3sl/iu;->a(Ljava/lang/String;)[B

    move-result-object p1

    .line 1045
    iput-object p1, p0, Lcom/amap/api/col/3sl/lu;->d:[B

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/lr;->b:Z

    iget-object v0, p0, Lcom/amap/api/col/3sl/lr;->a:Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    .line 31
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    return-object p1
.end method

.method public final b([B)V
    .locals 2

    .line 39
    invoke-static {p1}, Lcom/amap/api/col/3sl/iu;->a([B)Ljava/lang/String;

    move-result-object p1

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/lr;->b:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/lr;->b:Z

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/lr;->a:Ljava/lang/StringBuilder;

    const-string v1, ","

    .line 43
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/lr;->a:Ljava/lang/StringBuilder;

    const-string v1, "{\"log\":\""

    .line 45
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\"}"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

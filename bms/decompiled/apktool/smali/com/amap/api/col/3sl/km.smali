.class public final Lcom/amap/api/col/3sl/km;
.super Lcom/amap/api/col/3sl/ko;
.source "ADDNumEncryptProcessor.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Lcom/amap/api/col/3sl/ko;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/amap/api/col/3sl/ko;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/ko;-><init>(Lcom/amap/api/col/3sl/ko;)V

    return-void
.end method


# virtual methods
.method protected final a([B)[B
    .locals 1

    .line 21
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 22
    invoke-static {p1}, Lcom/amap/api/col/3sl/iu;->a([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "||1"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 23
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/amap/api/col/3sl/iu;->a(Ljava/lang/String;)[B

    move-result-object p1

    return-object p1
.end method

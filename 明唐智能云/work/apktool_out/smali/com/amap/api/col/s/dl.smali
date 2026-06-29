.class public final Lcom/amap/api/col/s/dl;
.super Lcom/amap/api/col/s/dm;
.source "Base64EncryptProcessor.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Lcom/amap/api/col/s/dm;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/amap/api/col/s/dm;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Lcom/amap/api/col/s/dm;-><init>(Lcom/amap/api/col/s/dm;)V

    return-void
.end method


# virtual methods
.method protected final a([B)[B
    .locals 0

    .line 21
    invoke-static {p1}, Lcom/amap/api/col/s/cb;->c([B)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/amap/api/col/s/ci;->a(Ljava/lang/String;)[B

    move-result-object p1

    return-object p1
.end method

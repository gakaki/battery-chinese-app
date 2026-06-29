.class public final Lcom/amap/api/col/3sl/kn;
.super Lcom/amap/api/col/3sl/ko;
.source "Base64EncryptProcessor.java"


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
    .locals 0

    .line 21
    invoke-static {p1}, Lcom/amap/api/col/3sl/im;->c([B)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/amap/api/col/3sl/iu;->a(Ljava/lang/String;)[B

    move-result-object p1

    return-object p1
.end method

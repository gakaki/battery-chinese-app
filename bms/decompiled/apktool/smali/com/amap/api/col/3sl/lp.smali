.class public final Lcom/amap/api/col/3sl/lp;
.super Lcom/amap/api/col/3sl/lu;
.source "EncryptRsaDataStrategy.java"


# instance fields
.field private a:Lcom/amap/api/col/3sl/ko;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 24
    invoke-direct {p0}, Lcom/amap/api/col/3sl/lu;-><init>()V

    .line 21
    new-instance v0, Lcom/amap/api/col/3sl/kq;

    invoke-direct {v0}, Lcom/amap/api/col/3sl/kq;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/lp;->a:Lcom/amap/api/col/3sl/ko;

    return-void
.end method

.method public constructor <init>(Lcom/amap/api/col/3sl/lu;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/lu;-><init>(Lcom/amap/api/col/3sl/lu;)V

    .line 21
    new-instance p1, Lcom/amap/api/col/3sl/kq;

    invoke-direct {p1}, Lcom/amap/api/col/3sl/kq;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3sl/lp;->a:Lcom/amap/api/col/3sl/ko;

    return-void
.end method


# virtual methods
.method protected final a([B)[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/cert/CertificateException;,
            Ljava/security/NoSuchAlgorithmException;,
            Ljava/io/IOException;,
            Ljavax/crypto/BadPaddingException;,
            Ljavax/crypto/IllegalBlockSizeException;,
            Ljavax/crypto/NoSuchPaddingException;,
            Ljava/security/InvalidKeyException;,
            Ljava/security/spec/InvalidKeySpecException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/lp;->a:Lcom/amap/api/col/3sl/ko;

    .line 37
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/ko;->b([B)[B

    move-result-object p1

    return-object p1
.end method

.class public final Lcom/amap/api/col/3l/ip;
.super Lcom/amap/api/col/3l/iu;
.source "EncryptRsaDataStrategy.java"


# instance fields
.field private a:Lcom/amap/api/col/3l/hp;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 24
    invoke-direct {p0}, Lcom/amap/api/col/3l/iu;-><init>()V

    .line 21
    new-instance v0, Lcom/amap/api/col/3l/hr;

    invoke-direct {v0}, Lcom/amap/api/col/3l/hr;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3l/ip;->a:Lcom/amap/api/col/3l/hp;

    return-void
.end method

.method public constructor <init>(Lcom/amap/api/col/3l/iu;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/iu;-><init>(Lcom/amap/api/col/3l/iu;)V

    .line 21
    new-instance p1, Lcom/amap/api/col/3l/hr;

    invoke-direct {p1}, Lcom/amap/api/col/3l/hr;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3l/ip;->a:Lcom/amap/api/col/3l/hp;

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

    .line 37
    iget-object v0, p0, Lcom/amap/api/col/3l/ip;->a:Lcom/amap/api/col/3l/hp;

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/hp;->b([B)[B

    move-result-object p1

    return-object p1
.end method

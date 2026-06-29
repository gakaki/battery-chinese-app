.class public final Lcom/amap/api/col/3sl/lq;
.super Lcom/amap/api/col/3sl/lu;
.source "HeaderAddStrategy.java"


# instance fields
.field private a:Landroid/content/Context;

.field private b:Ljava/lang/String;

.field private e:Lcom/amap/api/col/3sl/ko;

.field private f:[Ljava/lang/Object;


# direct methods
.method public varargs constructor <init>(Landroid/content/Context;Lcom/amap/api/col/3sl/lu;Lcom/amap/api/col/3sl/ko;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 0

    .line 47
    invoke-direct {p0, p2}, Lcom/amap/api/col/3sl/lu;-><init>(Lcom/amap/api/col/3sl/lu;)V

    iput-object p1, p0, Lcom/amap/api/col/3sl/lq;->a:Landroid/content/Context;

    iput-object p4, p0, Lcom/amap/api/col/3sl/lq;->b:Ljava/lang/String;

    iput-object p3, p0, Lcom/amap/api/col/3sl/lq;->e:Lcom/amap/api/col/3sl/ko;

    iput-object p5, p0, Lcom/amap/api/col/3sl/lq;->f:[Ljava/lang/Object;

    return-void
.end method

.method private b()Ljava/lang/String;
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/lq;->b:Ljava/lang/String;

    .line 94
    invoke-static {v0}, Lcom/amap/api/col/3sl/iu;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/amap/api/col/3sl/lq;->f:[Ljava/lang/Object;

    .line 93
    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 100
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    const-string v1, "ofm"

    const-string v2, "gpj"

    .line 101
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, ""

    :goto_0
    return-object v0
.end method


# virtual methods
.method protected final a([B)[B
    .locals 3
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

    .line 59
    invoke-static {p1}, Lcom/amap/api/col/3sl/iu;->a([B)Ljava/lang/String;

    move-result-object p1

    .line 60
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 1110
    :cond_0
    invoke-direct {p0}, Lcom/amap/api/col/3sl/lq;->b()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/amap/api/col/3sl/lq;->e:Lcom/amap/api/col/3sl/ko;

    .line 1112
    invoke-static {v0}, Lcom/amap/api/col/3sl/iu;->a(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/amap/api/col/3sl/ko;->b([B)[B

    move-result-object v0

    .line 1111
    invoke-static {v0}, Lcom/amap/api/col/3sl/iu;->a([B)Ljava/lang/String;

    move-result-object v0

    .line 65
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "{\"pinfo\":\""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 66
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\",\"els\":["

    .line 67
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "]}"

    .line 69
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 71
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/amap/api/col/3sl/iu;->a(Ljava/lang/String;)[B

    move-result-object p1

    return-object p1
.end method

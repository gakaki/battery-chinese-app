.class public final Lcom/amap/api/col/3l/iq;
.super Lcom/amap/api/col/3l/iu;
.source "HeaderAddStrategy.java"


# instance fields
.field private a:Landroid/content/Context;

.field private b:Ljava/lang/String;

.field private e:Lcom/amap/api/col/3l/hp;

.field private f:[Ljava/lang/Object;


# direct methods
.method public varargs constructor <init>(Landroid/content/Context;Lcom/amap/api/col/3l/iu;Lcom/amap/api/col/3l/hp;Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 0

    .line 47
    invoke-direct {p0, p2}, Lcom/amap/api/col/3l/iu;-><init>(Lcom/amap/api/col/3l/iu;)V

    .line 48
    iput-object p1, p0, Lcom/amap/api/col/3l/iq;->a:Landroid/content/Context;

    .line 49
    iput-object p4, p0, Lcom/amap/api/col/3l/iq;->b:Ljava/lang/String;

    .line 50
    iput-object p3, p0, Lcom/amap/api/col/3l/iq;->e:Lcom/amap/api/col/3l/hp;

    .line 51
    iput-object p5, p0, Lcom/amap/api/col/3l/iq;->f:[Ljava/lang/Object;

    return-void
.end method

.method private b()Ljava/lang/String;
    .locals 3

    .line 93
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/iq;->b:Ljava/lang/String;

    .line 94
    invoke-static {v0}, Lcom/amap/api/col/3l/fv;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/amap/api/col/3l/iq;->f:[Ljava/lang/Object;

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
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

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
    invoke-static {p1}, Lcom/amap/api/col/3l/fv;->a([B)Ljava/lang/String;

    move-result-object p1

    .line 60
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 1110
    :cond_0
    invoke-direct {p0}, Lcom/amap/api/col/3l/iq;->b()Ljava/lang/String;

    move-result-object v0

    .line 1111
    iget-object v1, p0, Lcom/amap/api/col/3l/iq;->e:Lcom/amap/api/col/3l/hp;

    .line 1112
    invoke-static {v0}, Lcom/amap/api/col/3l/fv;->a(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/amap/api/col/3l/hp;->b([B)[B

    move-result-object v0

    .line 1111
    invoke-static {v0}, Lcom/amap/api/col/3l/fv;->a([B)Ljava/lang/String;

    move-result-object v0

    .line 65
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "{\"pinfo\":\""

    .line 66
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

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

    invoke-static {p1}, Lcom/amap/api/col/3l/fv;->a(Ljava/lang/String;)[B

    move-result-object p1

    return-object p1
.end method

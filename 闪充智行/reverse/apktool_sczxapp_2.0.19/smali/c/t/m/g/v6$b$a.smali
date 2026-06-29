.class public Lc/t/m/g/v6$b$a;
.super Ljava/lang/Object;
.source "TML"

# interfaces
.implements Lc/t/m/g/o4$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lc/t/m/g/v6$b;->c()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lc/t/m/g/v6$b;


# direct methods
.method public constructor <init>(Lc/t/m/g/v6$b;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/v6$b$a;->a:Lc/t/m/g/v6$b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .locals 2

    .line 30
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "requestNtrip failed ,desc="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "RTK"

    invoke-static {v0, p1}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public a([B)V
    .locals 3

    .line 1
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v0

    const-string v1, "RTK"

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "ntrip recv, size: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v2, p1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    array-length v0, p1

    const/16 v2, 0x80

    if-le v0, v2, :cond_6

    .line 3
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p1}, Ljava/lang/String;-><init>([B)V

    invoke-static {v0}, Lc/t/m/g/s3;->a(Ljava/lang/String;)[B

    move-result-object p1

    iget-object v0, p0, Lc/t/m/g/v6$b$a;->a:Lc/t/m/g/v6$b;

    iget-object v0, v0, Lc/t/m/g/v6$b;->e:[B

    invoke-static {p1, v0, v0}, Lc/t/m/g/e4;->a([B[B[B)[B

    move-result-object p1

    if-eqz p1, :cond_5

    .line 4
    array-length v0, p1

    if-nez v0, :cond_1

    goto :goto_1

    .line 8
    :cond_1
    invoke-static {p1}, Lc/t/m/g/y3;->b([B)[B

    move-result-object p1

    if-eqz p1, :cond_4

    .line 9
    array-length v0, p1

    if-nez v0, :cond_2

    goto :goto_0

    .line 13
    :cond_2
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ntrip decode succ, size:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v1, p1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TxRtkProvider"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 15
    :cond_3
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    const-string v1, "ntrip"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-static {v0, p1}, Lcom/tencent/tencentmap/lbssdk/officialservice/TencentRtkJni;->setGlobalConfigStringValue([B[B)V

    return-void

    .line 16
    :cond_4
    :goto_0
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result p1

    if-eqz p1, :cond_7

    const-string p1, "unzip fail"

    invoke-static {v1, p1}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 17
    :cond_5
    :goto_1
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result p1

    if-eqz p1, :cond_7

    const-string p1, "aes decode fail"

    invoke-static {v1, p1}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 29
    :cond_6
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v0

    if-eqz v0, :cond_7

    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p1}, Ljava/lang/String;-><init>([B)V

    const-string p1, "ntrip error, "

    invoke-virtual {p1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    return-void
.end method

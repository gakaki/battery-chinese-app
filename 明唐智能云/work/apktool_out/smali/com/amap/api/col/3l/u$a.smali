.class Lcom/amap/api/col/3l/u$a;
.super Ljava/lang/Object;
.source "AuthTaskDownload.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/u;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# instance fields
.field protected a:Ljava/lang/String;

.field protected b:Ljava/lang/String;

.field protected c:Ljava/lang/String;

.field protected d:Ljava/lang/String;

.field protected e:Ljava/lang/String;

.field protected f:Lcom/amap/api/col/3l/u$c;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 245
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 246
    iput-object p1, p0, Lcom/amap/api/col/3l/u$a;->a:Ljava/lang/String;

    .line 247
    iput-object p2, p0, Lcom/amap/api/col/3l/u$a;->b:Ljava/lang/String;

    .line 248
    iput-object p3, p0, Lcom/amap/api/col/3l/u$a;->c:Ljava/lang/String;

    .line 249
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ".tmp"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/u$a;->d:Ljava/lang/String;

    .line 250
    iput-object p4, p0, Lcom/amap/api/col/3l/u$a;->e:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .locals 1

    .line 255
    iget-object v0, p0, Lcom/amap/api/col/3l/u$a;->a:Ljava/lang/String;

    return-object v0
.end method

.method public final a(Lcom/amap/api/col/3l/u$c;)V
    .locals 0

    .line 279
    iput-object p1, p0, Lcom/amap/api/col/3l/u$a;->f:Lcom/amap/api/col/3l/u$c;

    return-void
.end method

.method public final b()Ljava/lang/String;
    .locals 1

    .line 263
    iget-object v0, p0, Lcom/amap/api/col/3l/u$a;->b:Ljava/lang/String;

    return-object v0
.end method

.method public final c()Ljava/lang/String;
    .locals 1

    .line 267
    iget-object v0, p0, Lcom/amap/api/col/3l/u$a;->d:Ljava/lang/String;

    return-object v0
.end method

.method public final d()Ljava/lang/String;
    .locals 1

    .line 271
    iget-object v0, p0, Lcom/amap/api/col/3l/u$a;->e:Ljava/lang/String;

    return-object v0
.end method

.method public final e()Lcom/amap/api/col/3l/u$c;
    .locals 1

    .line 283
    iget-object v0, p0, Lcom/amap/api/col/3l/u$a;->f:Lcom/amap/api/col/3l/u$c;

    return-object v0
.end method

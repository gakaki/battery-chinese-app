.class public final Lcom/amap/api/col/3sl/ns;
.super Ljava/lang/Object;
.source "AmapWifi.java"


# instance fields
.field public a:J

.field public b:Ljava/lang/String;

.field public c:I

.field public d:I

.field public e:J

.field public f:J

.field public g:S

.field public h:Z


# direct methods
.method public constructor <init>(Z)V
    .locals 2

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, -0x71

    iput v0, p0, Lcom/amap/api/col/3sl/ns;->c:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/amap/api/col/3sl/ns;->f:J

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/ns;->h:Z

    return-void
.end method

.method public static a(Ljava/lang/String;)J
    .locals 13

    const-wide/16 v0, 0x0

    if-eqz p0, :cond_7

    .line 109
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_0

    goto :goto_3

    .line 116
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    const/4 v3, 0x0

    move-wide v4, v0

    :goto_0
    if-ltz v2, :cond_5

    .line 117
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v6

    int-to-long v6, v6

    const-wide/16 v8, 0x30

    cmp-long v10, v6, v8

    if-ltz v10, :cond_1

    const-wide/16 v10, 0x39

    cmp-long v12, v6, v10

    if-gtz v12, :cond_1

    :goto_1
    sub-long/2addr v6, v8

    shl-long/2addr v6, v3

    add-long/2addr v4, v6

    add-int/lit8 v3, v3, 0x4

    goto :goto_2

    :cond_1
    const-wide/16 v8, 0x61

    cmp-long v10, v6, v8

    if-ltz v10, :cond_2

    const-wide/16 v8, 0x66

    cmp-long v10, v6, v8

    if-gtz v10, :cond_2

    const-wide/16 v8, 0x57

    goto :goto_1

    :cond_2
    const-wide/16 v8, 0x41

    cmp-long v10, v6, v8

    if-ltz v10, :cond_3

    const-wide/16 v8, 0x46

    cmp-long v10, v6, v8

    if-gtz v10, :cond_3

    const-wide/16 v8, 0x37

    goto :goto_1

    :cond_3
    const-wide/16 v8, 0x3a

    cmp-long v10, v6, v8

    if-eqz v10, :cond_4

    const-wide/16 v8, 0x7c

    cmp-long v10, v6, v8

    if-eqz v10, :cond_4

    return-wide v0

    :cond_4
    :goto_2
    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    :cond_5
    const/16 p0, 0x30

    if-eq v3, p0, :cond_6

    return-wide v0

    :cond_6
    return-wide v4

    :cond_7
    :goto_3
    return-wide v0
.end method

.method public static a(J)Ljava/lang/String;
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-ltz v2, :cond_1

    const-wide v0, 0xffffffffffffL

    cmp-long v2, p0, v0

    if-lez v2, :cond_0

    goto :goto_0

    .line 97
    :cond_0
    invoke-static {p0, p1}, Lcom/amap/api/col/3sl/oa;->a(J)[B

    move-result-object p0

    const-string p1, ":"

    .line 98
    invoke-static {p0, p1}, Lcom/amap/api/col/3sl/oa;->a([BLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private b()Lcom/amap/api/col/3sl/ns;
    .locals 3

    .line 61
    new-instance v0, Lcom/amap/api/col/3sl/ns;

    iget-boolean v1, p0, Lcom/amap/api/col/3sl/ns;->h:Z

    invoke-direct {v0, v1}, Lcom/amap/api/col/3sl/ns;-><init>(Z)V

    iget-wide v1, p0, Lcom/amap/api/col/3sl/ns;->a:J

    iput-wide v1, v0, Lcom/amap/api/col/3sl/ns;->a:J

    iget-object v1, p0, Lcom/amap/api/col/3sl/ns;->b:Ljava/lang/String;

    iput-object v1, v0, Lcom/amap/api/col/3sl/ns;->b:Ljava/lang/String;

    iget v1, p0, Lcom/amap/api/col/3sl/ns;->c:I

    iput v1, v0, Lcom/amap/api/col/3sl/ns;->c:I

    iget v1, p0, Lcom/amap/api/col/3sl/ns;->d:I

    iput v1, v0, Lcom/amap/api/col/3sl/ns;->d:I

    iget-wide v1, p0, Lcom/amap/api/col/3sl/ns;->e:J

    iput-wide v1, v0, Lcom/amap/api/col/3sl/ns;->e:J

    iget-wide v1, p0, Lcom/amap/api/col/3sl/ns;->f:J

    iput-wide v1, v0, Lcom/amap/api/col/3sl/ns;->f:J

    iget-short v1, p0, Lcom/amap/api/col/3sl/ns;->g:S

    iput-short v1, v0, Lcom/amap/api/col/3sl/ns;->g:S

    iget-boolean v1, p0, Lcom/amap/api/col/3sl/ns;->h:Z

    iput-boolean v1, v0, Lcom/amap/api/col/3sl/ns;->h:Z

    return-object v0
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .locals 3

    .line 57
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v1, p0, Lcom/amap/api/col/3sl/ns;->h:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, "#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/amap/api/col/3sl/ns;->a:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 9
    invoke-direct {p0}, Lcom/amap/api/col/3sl/ns;->b()Lcom/amap/api/col/3sl/ns;

    move-result-object v0

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    .line 75
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AmapWifi{mac="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/amap/api/col/3sl/ns;->a:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", ssid=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/amap/api/col/3sl/ns;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', rssi="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/col/3sl/ns;->c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", frequency="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/col/3sl/ns;->d:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", timestamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/amap/api/col/3sl/ns;->e:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", lastUpdateUtcMills="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/amap/api/col/3sl/ns;->f:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", freshness="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-short v1, p0, Lcom/amap/api/col/3sl/ns;->g:S

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", connected="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/amap/api/col/3sl/ns;->h:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.class public abstract Lcom/amap/api/col/3l/kl;
.super Ljava/lang/Object;
.source "AmapCell.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public c:I

.field public d:I

.field public e:J

.field public f:J

.field public g:I

.field public h:Z

.field public i:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 14
    iput-object v0, p0, Lcom/amap/api/col/3l/kl;->a:Ljava/lang/String;

    .line 19
    iput-object v0, p0, Lcom/amap/api/col/3l/kl;->b:Ljava/lang/String;

    const/16 v0, 0x63

    .line 27
    iput v0, p0, Lcom/amap/api/col/3l/kl;->c:I

    const v0, 0x7fffffff

    .line 34
    iput v0, p0, Lcom/amap/api/col/3l/kl;->d:I

    const-wide/16 v0, 0x0

    .line 43
    iput-wide v0, p0, Lcom/amap/api/col/3l/kl;->e:J

    .line 56
    iput-wide v0, p0, Lcom/amap/api/col/3l/kl;->f:J

    const/4 v0, 0x0

    .line 62
    iput v0, p0, Lcom/amap/api/col/3l/kl;->g:I

    const/4 v0, 0x1

    .line 77
    iput-boolean v0, p0, Lcom/amap/api/col/3l/kl;->i:Z

    return-void
.end method

.method public constructor <init>(ZZ)V
    .locals 2

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 14
    iput-object v0, p0, Lcom/amap/api/col/3l/kl;->a:Ljava/lang/String;

    .line 19
    iput-object v0, p0, Lcom/amap/api/col/3l/kl;->b:Ljava/lang/String;

    const/16 v0, 0x63

    .line 27
    iput v0, p0, Lcom/amap/api/col/3l/kl;->c:I

    const v0, 0x7fffffff

    .line 34
    iput v0, p0, Lcom/amap/api/col/3l/kl;->d:I

    const-wide/16 v0, 0x0

    .line 43
    iput-wide v0, p0, Lcom/amap/api/col/3l/kl;->e:J

    .line 56
    iput-wide v0, p0, Lcom/amap/api/col/3l/kl;->f:J

    const/4 v0, 0x0

    .line 62
    iput v0, p0, Lcom/amap/api/col/3l/kl;->g:I

    const/4 v0, 0x1

    .line 77
    iput-boolean v0, p0, Lcom/amap/api/col/3l/kl;->i:Z

    .line 83
    iput-boolean p1, p0, Lcom/amap/api/col/3l/kl;->h:Z

    .line 84
    iput-boolean p2, p0, Lcom/amap/api/col/3l/kl;->i:Z

    return-void
.end method

.method private static a(Ljava/lang/String;)I
    .locals 0

    .line 155
    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 157
    invoke-static {p0}, Lcom/amap/api/col/3l/kv;->a(Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public abstract a()Lcom/amap/api/col/3l/kl;
.end method

.method public final a(Lcom/amap/api/col/3l/kl;)V
    .locals 2

    .line 168
    iget-object v0, p1, Lcom/amap/api/col/3l/kl;->a:Ljava/lang/String;

    iput-object v0, p0, Lcom/amap/api/col/3l/kl;->a:Ljava/lang/String;

    .line 169
    iget-object v0, p1, Lcom/amap/api/col/3l/kl;->b:Ljava/lang/String;

    iput-object v0, p0, Lcom/amap/api/col/3l/kl;->b:Ljava/lang/String;

    .line 170
    iget v0, p1, Lcom/amap/api/col/3l/kl;->c:I

    iput v0, p0, Lcom/amap/api/col/3l/kl;->c:I

    .line 171
    iget v0, p1, Lcom/amap/api/col/3l/kl;->d:I

    iput v0, p0, Lcom/amap/api/col/3l/kl;->d:I

    .line 172
    iget-wide v0, p1, Lcom/amap/api/col/3l/kl;->e:J

    iput-wide v0, p0, Lcom/amap/api/col/3l/kl;->e:J

    .line 173
    iget-wide v0, p1, Lcom/amap/api/col/3l/kl;->f:J

    iput-wide v0, p0, Lcom/amap/api/col/3l/kl;->f:J

    .line 174
    iget v0, p1, Lcom/amap/api/col/3l/kl;->g:I

    iput v0, p0, Lcom/amap/api/col/3l/kl;->g:I

    .line 175
    iget-boolean v0, p1, Lcom/amap/api/col/3l/kl;->h:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3l/kl;->h:Z

    .line 176
    iget-boolean p1, p1, Lcom/amap/api/col/3l/kl;->i:Z

    iput-boolean p1, p0, Lcom/amap/api/col/3l/kl;->i:Z

    return-void
.end method

.method public final b()I
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/amap/api/col/3l/kl;->a:Ljava/lang/String;

    invoke-static {v0}, Lcom/amap/api/col/3l/kl;->a(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public final c()I
    .locals 1

    .line 113
    iget-object v0, p0, Lcom/amap/api/col/3l/kl;->b:Ljava/lang/String;

    invoke-static {v0}, Lcom/amap/api/col/3l/kl;->a(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 7
    invoke-virtual {p0}, Lcom/amap/api/col/3l/kl;->a()Lcom/amap/api/col/3l/kl;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 195
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AmapCell{mcc="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/amap/api/col/3l/kl;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mnc="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/amap/api/col/3l/kl;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", signalStrength="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/col/3l/kl;->c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", asulevel="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/col/3l/kl;->d:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", lastUpdateSystemMills="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/amap/api/col/3l/kl;->e:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", lastUpdateUtcMills="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/amap/api/col/3l/kl;->f:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", age="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/col/3l/kl;->g:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", main="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/amap/api/col/3l/kl;->h:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", newapi="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/amap/api/col/3l/kl;->i:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

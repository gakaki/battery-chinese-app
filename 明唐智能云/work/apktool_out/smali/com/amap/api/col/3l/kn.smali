.class public final Lcom/amap/api/col/3l/kn;
.super Lcom/amap/api/col/3l/kl;
.source "AmapCellGsm.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field public j:I

.field public k:I

.field public l:I

.field public m:I

.field public n:I

.field public o:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 52
    invoke-direct {p0}, Lcom/amap/api/col/3l/kl;-><init>()V

    const/4 v0, 0x0

    .line 18
    iput v0, p0, Lcom/amap/api/col/3l/kn;->j:I

    .line 25
    iput v0, p0, Lcom/amap/api/col/3l/kn;->k:I

    const v0, 0x7fffffff

    .line 32
    iput v0, p0, Lcom/amap/api/col/3l/kn;->l:I

    .line 39
    iput v0, p0, Lcom/amap/api/col/3l/kn;->m:I

    .line 44
    iput v0, p0, Lcom/amap/api/col/3l/kn;->n:I

    .line 50
    iput v0, p0, Lcom/amap/api/col/3l/kn;->o:I

    return-void
.end method

.method public constructor <init>(ZZ)V
    .locals 0

    .line 56
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3l/kl;-><init>(ZZ)V

    const/4 p1, 0x0

    .line 18
    iput p1, p0, Lcom/amap/api/col/3l/kn;->j:I

    .line 25
    iput p1, p0, Lcom/amap/api/col/3l/kn;->k:I

    const p1, 0x7fffffff

    .line 32
    iput p1, p0, Lcom/amap/api/col/3l/kn;->l:I

    .line 39
    iput p1, p0, Lcom/amap/api/col/3l/kn;->m:I

    .line 44
    iput p1, p0, Lcom/amap/api/col/3l/kn;->n:I

    .line 50
    iput p1, p0, Lcom/amap/api/col/3l/kn;->o:I

    return-void
.end method


# virtual methods
.method public final a()Lcom/amap/api/col/3l/kl;
    .locals 3

    .line 71
    new-instance v0, Lcom/amap/api/col/3l/kn;

    iget-boolean v1, p0, Lcom/amap/api/col/3l/kn;->h:Z

    iget-boolean v2, p0, Lcom/amap/api/col/3l/kn;->i:Z

    invoke-direct {v0, v1, v2}, Lcom/amap/api/col/3l/kn;-><init>(ZZ)V

    .line 72
    invoke-virtual {v0, p0}, Lcom/amap/api/col/3l/kn;->a(Lcom/amap/api/col/3l/kl;)V

    .line 73
    iget v1, p0, Lcom/amap/api/col/3l/kn;->j:I

    iput v1, v0, Lcom/amap/api/col/3l/kn;->j:I

    .line 74
    iget v1, p0, Lcom/amap/api/col/3l/kn;->k:I

    iput v1, v0, Lcom/amap/api/col/3l/kn;->k:I

    .line 75
    iget v1, p0, Lcom/amap/api/col/3l/kn;->l:I

    iput v1, v0, Lcom/amap/api/col/3l/kn;->l:I

    .line 76
    iget v1, p0, Lcom/amap/api/col/3l/kn;->m:I

    iput v1, v0, Lcom/amap/api/col/3l/kn;->m:I

    .line 77
    iget v1, p0, Lcom/amap/api/col/3l/kn;->n:I

    iput v1, v0, Lcom/amap/api/col/3l/kn;->n:I

    .line 78
    iget v1, p0, Lcom/amap/api/col/3l/kn;->o:I

    iput v1, v0, Lcom/amap/api/col/3l/kn;->o:I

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
    invoke-virtual {p0}, Lcom/amap/api/col/3l/kn;->a()Lcom/amap/api/col/3l/kl;

    move-result-object v0

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    .line 84
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AmapCellGsm{lac="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/amap/api/col/3l/kn;->j:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", cid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/col/3l/kn;->k:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", psc="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/col/3l/kn;->l:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", arfcn="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/col/3l/kn;->m:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", bsic="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/col/3l/kn;->n:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", timingAdvance="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/col/3l/kn;->o:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mcc=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/amap/api/col/3l/kn;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", mnc=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/amap/api/col/3l/kn;->b:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", signalStrength="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/col/3l/kn;->c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", asuLevel="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/col/3l/kn;->d:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", lastUpdateSystemMills="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/amap/api/col/3l/kn;->e:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", lastUpdateUtcMills="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/amap/api/col/3l/kn;->f:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", age="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/col/3l/kn;->g:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", main="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/amap/api/col/3l/kn;->h:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", newApi="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/amap/api/col/3l/kn;->i:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

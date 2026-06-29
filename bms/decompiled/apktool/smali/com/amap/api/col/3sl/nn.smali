.class public final Lcom/amap/api/col/3sl/nn;
.super Lcom/amap/api/col/3sl/nl;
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
    invoke-direct {p0}, Lcom/amap/api/col/3sl/nl;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/amap/api/col/3sl/nn;->j:I

    iput v0, p0, Lcom/amap/api/col/3sl/nn;->k:I

    const v0, 0x7fffffff

    iput v0, p0, Lcom/amap/api/col/3sl/nn;->l:I

    iput v0, p0, Lcom/amap/api/col/3sl/nn;->m:I

    iput v0, p0, Lcom/amap/api/col/3sl/nn;->n:I

    iput v0, p0, Lcom/amap/api/col/3sl/nn;->o:I

    return-void
.end method

.method public constructor <init>(ZZ)V
    .locals 0

    .line 56
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3sl/nl;-><init>(ZZ)V

    const/4 p1, 0x0

    iput p1, p0, Lcom/amap/api/col/3sl/nn;->j:I

    iput p1, p0, Lcom/amap/api/col/3sl/nn;->k:I

    const p1, 0x7fffffff

    iput p1, p0, Lcom/amap/api/col/3sl/nn;->l:I

    iput p1, p0, Lcom/amap/api/col/3sl/nn;->m:I

    iput p1, p0, Lcom/amap/api/col/3sl/nn;->n:I

    iput p1, p0, Lcom/amap/api/col/3sl/nn;->o:I

    return-void
.end method


# virtual methods
.method public final a()Lcom/amap/api/col/3sl/nl;
    .locals 3

    .line 71
    new-instance v0, Lcom/amap/api/col/3sl/nn;

    iget-boolean v1, p0, Lcom/amap/api/col/3sl/nn;->h:Z

    iget-boolean v2, p0, Lcom/amap/api/col/3sl/nn;->i:Z

    invoke-direct {v0, v1, v2}, Lcom/amap/api/col/3sl/nn;-><init>(ZZ)V

    .line 72
    invoke-virtual {v0, p0}, Lcom/amap/api/col/3sl/nn;->a(Lcom/amap/api/col/3sl/nl;)V

    iget v1, p0, Lcom/amap/api/col/3sl/nn;->j:I

    iput v1, v0, Lcom/amap/api/col/3sl/nn;->j:I

    iget v1, p0, Lcom/amap/api/col/3sl/nn;->k:I

    iput v1, v0, Lcom/amap/api/col/3sl/nn;->k:I

    iget v1, p0, Lcom/amap/api/col/3sl/nn;->l:I

    iput v1, v0, Lcom/amap/api/col/3sl/nn;->l:I

    iget v1, p0, Lcom/amap/api/col/3sl/nn;->m:I

    iput v1, v0, Lcom/amap/api/col/3sl/nn;->m:I

    iget v1, p0, Lcom/amap/api/col/3sl/nn;->n:I

    iput v1, v0, Lcom/amap/api/col/3sl/nn;->n:I

    iget v1, p0, Lcom/amap/api/col/3sl/nn;->o:I

    iput v1, v0, Lcom/amap/api/col/3sl/nn;->o:I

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
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/nn;->a()Lcom/amap/api/col/3sl/nl;

    move-result-object v0

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    .line 84
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AmapCellGsm{lac="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/amap/api/col/3sl/nn;->j:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", cid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/col/3sl/nn;->k:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", psc="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/col/3sl/nn;->l:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", arfcn="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/col/3sl/nn;->m:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", bsic="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/col/3sl/nn;->n:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", timingAdvance="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/col/3sl/nn;->o:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mcc=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/amap/api/col/3sl/nn;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', mnc=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/amap/api/col/3sl/nn;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', signalStrength="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/col/3sl/nn;->c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", asuLevel="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/col/3sl/nn;->d:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", lastUpdateSystemMills="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/amap/api/col/3sl/nn;->e:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", lastUpdateUtcMills="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/amap/api/col/3sl/nn;->f:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", age="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/col/3sl/nn;->g:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", main="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/amap/api/col/3sl/nn;->h:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", newApi="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/amap/api/col/3sl/nn;->i:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

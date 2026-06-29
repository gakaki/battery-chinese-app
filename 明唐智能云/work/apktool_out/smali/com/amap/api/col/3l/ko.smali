.class public final Lcom/amap/api/col/3l/ko;
.super Lcom/amap/api/col/3l/kl;
.source "AmapCellLte.java"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field public j:I

.field public k:I

.field public l:I

.field public m:I

.field public n:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 48
    invoke-direct {p0}, Lcom/amap/api/col/3l/kl;-><init>()V

    const/4 v0, 0x0

    .line 17
    iput v0, p0, Lcom/amap/api/col/3l/ko;->j:I

    .line 23
    iput v0, p0, Lcom/amap/api/col/3l/ko;->k:I

    const v0, 0x7fffffff

    .line 31
    iput v0, p0, Lcom/amap/api/col/3l/ko;->l:I

    .line 38
    iput v0, p0, Lcom/amap/api/col/3l/ko;->m:I

    .line 46
    iput v0, p0, Lcom/amap/api/col/3l/ko;->n:I

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 1

    const/4 v0, 0x1

    .line 52
    invoke-direct {p0, p1, v0}, Lcom/amap/api/col/3l/kl;-><init>(ZZ)V

    const/4 p1, 0x0

    .line 17
    iput p1, p0, Lcom/amap/api/col/3l/ko;->j:I

    .line 23
    iput p1, p0, Lcom/amap/api/col/3l/ko;->k:I

    const p1, 0x7fffffff

    .line 31
    iput p1, p0, Lcom/amap/api/col/3l/ko;->l:I

    .line 38
    iput p1, p0, Lcom/amap/api/col/3l/ko;->m:I

    .line 46
    iput p1, p0, Lcom/amap/api/col/3l/ko;->n:I

    return-void
.end method


# virtual methods
.method public final a()Lcom/amap/api/col/3l/kl;
    .locals 2

    .line 67
    new-instance v0, Lcom/amap/api/col/3l/ko;

    iget-boolean v1, p0, Lcom/amap/api/col/3l/ko;->h:Z

    invoke-direct {v0, v1}, Lcom/amap/api/col/3l/ko;-><init>(Z)V

    .line 68
    invoke-virtual {v0, p0}, Lcom/amap/api/col/3l/ko;->a(Lcom/amap/api/col/3l/kl;)V

    .line 69
    iget v1, p0, Lcom/amap/api/col/3l/ko;->j:I

    iput v1, v0, Lcom/amap/api/col/3l/ko;->j:I

    .line 70
    iget v1, p0, Lcom/amap/api/col/3l/ko;->k:I

    iput v1, v0, Lcom/amap/api/col/3l/ko;->k:I

    .line 71
    iget v1, p0, Lcom/amap/api/col/3l/ko;->l:I

    iput v1, v0, Lcom/amap/api/col/3l/ko;->l:I

    .line 72
    iget v1, p0, Lcom/amap/api/col/3l/ko;->m:I

    iput v1, v0, Lcom/amap/api/col/3l/ko;->m:I

    .line 73
    iget v1, p0, Lcom/amap/api/col/3l/ko;->n:I

    iput v1, v0, Lcom/amap/api/col/3l/ko;->n:I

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
    invoke-virtual {p0}, Lcom/amap/api/col/3l/ko;->a()Lcom/amap/api/col/3l/kl;

    move-result-object v0

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    .line 79
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AmapCellLte{tac="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/amap/api/col/3l/ko;->j:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", ci="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/col/3l/ko;->k:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", pci="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/col/3l/ko;->l:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", earfcn="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/col/3l/ko;->m:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", timingAdvance="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/col/3l/ko;->n:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mcc=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/amap/api/col/3l/ko;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", mnc=\'"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/amap/api/col/3l/ko;->b:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", signalStrength="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/col/3l/ko;->c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", asuLevel="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/col/3l/ko;->d:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", lastUpdateSystemMills="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/amap/api/col/3l/ko;->e:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", lastUpdateUtcMills="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/amap/api/col/3l/ko;->f:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", age="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/amap/api/col/3l/ko;->g:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", main="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/amap/api/col/3l/ko;->h:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", newApi="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/amap/api/col/3l/ko;->i:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

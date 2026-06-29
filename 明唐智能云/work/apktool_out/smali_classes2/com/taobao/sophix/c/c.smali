.class public Lcom/taobao/sophix/c/c;
.super Ljava/lang/Object;
.source "Sophix"


# static fields
.field private static j:Ljava/lang/String;

.field private static k:Ljava/util/concurrent/atomic/AtomicInteger;


# instance fields
.field public a:Ljava/lang/String;

.field public b:I

.field public c:Ljava/lang/String;

.field public d:I

.field public e:J

.field public f:I

.field public g:J

.field public h:I

.field public i:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 45
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/taobao/sophix/c/c;->j:Ljava/lang/String;

    .line 46
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lcom/taobao/sophix/c/c;->k:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 3

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x270f

    .line 39
    iput-wide v0, p0, Lcom/taobao/sophix/c/c;->e:J

    const/16 v2, -0x270f

    .line 40
    iput v2, p0, Lcom/taobao/sophix/c/c;->f:I

    .line 41
    iput-wide v0, p0, Lcom/taobao/sophix/c/c;->g:J

    .line 42
    iput v2, p0, Lcom/taobao/sophix/c/c;->h:I

    .line 43
    iput v2, p0, Lcom/taobao/sophix/c/c;->i:I

    .line 49
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/taobao/sophix/c/c;->j:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/taobao/sophix/c/c;->k:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/sophix/c/c;->a:Ljava/lang/String;

    .line 50
    iput p1, p0, Lcom/taobao/sophix/c/c;->b:I

    return-void
.end method

.method public constructor <init>(Lcom/taobao/sophix/c/c;)V
    .locals 3

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x270f

    .line 39
    iput-wide v0, p0, Lcom/taobao/sophix/c/c;->e:J

    const/16 v2, -0x270f

    .line 40
    iput v2, p0, Lcom/taobao/sophix/c/c;->f:I

    .line 41
    iput-wide v0, p0, Lcom/taobao/sophix/c/c;->g:J

    .line 42
    iput v2, p0, Lcom/taobao/sophix/c/c;->h:I

    .line 43
    iput v2, p0, Lcom/taobao/sophix/c/c;->i:I

    .line 54
    iget-object v0, p1, Lcom/taobao/sophix/c/c;->a:Ljava/lang/String;

    iput-object v0, p0, Lcom/taobao/sophix/c/c;->a:Ljava/lang/String;

    .line 55
    iget v0, p1, Lcom/taobao/sophix/c/c;->b:I

    iput v0, p0, Lcom/taobao/sophix/c/c;->b:I

    .line 56
    iget-object v0, p1, Lcom/taobao/sophix/c/c;->c:Ljava/lang/String;

    iput-object v0, p0, Lcom/taobao/sophix/c/c;->c:Ljava/lang/String;

    .line 57
    iget v0, p1, Lcom/taobao/sophix/c/c;->d:I

    iput v0, p0, Lcom/taobao/sophix/c/c;->d:I

    .line 58
    iget-wide v0, p1, Lcom/taobao/sophix/c/c;->e:J

    iput-wide v0, p0, Lcom/taobao/sophix/c/c;->e:J

    .line 59
    iget v0, p1, Lcom/taobao/sophix/c/c;->f:I

    iput v0, p0, Lcom/taobao/sophix/c/c;->f:I

    .line 60
    iget-wide v0, p1, Lcom/taobao/sophix/c/c;->g:J

    iput-wide v0, p0, Lcom/taobao/sophix/c/c;->g:J

    .line 61
    iget v0, p1, Lcom/taobao/sophix/c/c;->h:I

    iput v0, p0, Lcom/taobao/sophix/c/c;->h:I

    .line 62
    iget p1, p1, Lcom/taobao/sophix/c/c;->i:I

    iput p1, p0, Lcom/taobao/sophix/c/c;->i:I

    return-void
.end method


# virtual methods
.method public a()V
    .locals 2

    const/4 v0, 0x0

    .line 66
    iput-object v0, p0, Lcom/taobao/sophix/c/c;->c:Ljava/lang/String;

    const-wide/16 v0, -0x270f

    .line 67
    iput-wide v0, p0, Lcom/taobao/sophix/c/c;->e:J

    const/16 v0, -0x270f

    .line 68
    iput v0, p0, Lcom/taobao/sophix/c/c;->i:I

    return-void
.end method

.method public b()Ljava/lang/String;
    .locals 8

    .line 72
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "path"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/taobao/sophix/c/c;->b:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 73
    iget-wide v2, p0, Lcom/taobao/sophix/c/c;->e:J

    const-wide/16 v4, -0x270f

    const-string v6, ","

    cmp-long v7, v2, v4

    if-eqz v7, :cond_0

    .line 74
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "cost"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/taobao/sophix/c/c;->e:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 76
    :cond_0
    iget-wide v2, p0, Lcom/taobao/sophix/c/c;->g:J

    cmp-long v7, v2, v4

    if-eqz v7, :cond_1

    .line 77
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "dex"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/taobao/sophix/c/c;->g:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 79
    :cond_1
    iget v2, p0, Lcom/taobao/sophix/c/c;->f:I

    const/16 v3, -0x270f

    if-eq v2, v3, :cond_2

    .line 80
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "genre"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/taobao/sophix/c/c;->f:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 82
    :cond_2
    iget v2, p0, Lcom/taobao/sophix/c/c;->h:I

    if-eq v2, v3, :cond_3

    .line 83
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "load"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/taobao/sophix/c/c;->h:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 85
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    .line 90
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PatchStat{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "id=\'"

    .line 91
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/taobao/sophix/c/c;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", path="

    .line 92
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/taobao/sophix/c/c;->b:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", status=\'"

    .line 93
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/taobao/sophix/c/c;->c:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v2, ", version=\'"

    .line 94
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/taobao/sophix/c/c;->d:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 95
    iget-wide v1, p0, Lcom/taobao/sophix/c/c;->e:J

    const-wide/16 v3, -0x270f

    cmp-long v5, v1, v3

    if-eqz v5, :cond_0

    const-string v1, ", cost="

    .line 96
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/taobao/sophix/c/c;->e:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 98
    :cond_0
    iget v1, p0, Lcom/taobao/sophix/c/c;->f:I

    const/16 v2, -0x270f

    if-eq v1, v2, :cond_1

    const-string v1, ", genre="

    .line 99
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/taobao/sophix/c/c;->f:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 101
    :cond_1
    iget-wide v5, p0, Lcom/taobao/sophix/c/c;->g:J

    cmp-long v1, v5, v3

    if-eqz v1, :cond_2

    const-string v1, ", dex="

    .line 102
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, p0, Lcom/taobao/sophix/c/c;->g:J

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 104
    :cond_2
    iget v1, p0, Lcom/taobao/sophix/c/c;->h:I

    if-eq v1, v2, :cond_3

    const-string v1, ", load="

    .line 105
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/taobao/sophix/c/c;->h:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 107
    :cond_3
    iget v1, p0, Lcom/taobao/sophix/c/c;->i:I

    if-eq v1, v2, :cond_4

    const-string v1, ", errorCode="

    .line 108
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/taobao/sophix/c/c;->i:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_4
    const/16 v1, 0x7d

    .line 110
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 111
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

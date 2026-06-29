.class public final Lcom/autonavi/aps/amapapi/restruct/d;
.super Ljava/lang/Object;
.source "Cgi.java"


# instance fields
.field public a:I

.field public b:I

.field public c:I

.field public d:I

.field public e:J

.field public f:I

.field public g:I

.field public h:I

.field public i:I

.field public j:I

.field public k:I

.field public l:I

.field public m:S

.field public n:Z

.field public o:I

.field public p:I

.field public q:I

.field public r:Z

.field public s:I

.field public t:J


# direct methods
.method public constructor <init>(IZ)V
    .locals 4

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/autonavi/aps/amapapi/restruct/d;->a:I

    iput v0, p0, Lcom/autonavi/aps/amapapi/restruct/d;->b:I

    iput v0, p0, Lcom/autonavi/aps/amapapi/restruct/d;->c:I

    iput v0, p0, Lcom/autonavi/aps/amapapi/restruct/d;->d:I

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->e:J

    iput v0, p0, Lcom/autonavi/aps/amapapi/restruct/d;->f:I

    iput v0, p0, Lcom/autonavi/aps/amapapi/restruct/d;->g:I

    iput v0, p0, Lcom/autonavi/aps/amapapi/restruct/d;->h:I

    iput v0, p0, Lcom/autonavi/aps/amapapi/restruct/d;->i:I

    iput v0, p0, Lcom/autonavi/aps/amapapi/restruct/d;->j:I

    const/16 v3, -0x71

    iput v3, p0, Lcom/autonavi/aps/amapapi/restruct/d;->k:I

    iput-short v0, p0, Lcom/autonavi/aps/amapapi/restruct/d;->m:S

    const/16 v0, 0x7fff

    iput v0, p0, Lcom/autonavi/aps/amapapi/restruct/d;->o:I

    const v0, 0x7fffffff

    iput v0, p0, Lcom/autonavi/aps/amapapi/restruct/d;->p:I

    iput v0, p0, Lcom/autonavi/aps/amapapi/restruct/d;->q:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/d;->r:Z

    const/16 v0, 0x63

    iput v0, p0, Lcom/autonavi/aps/amapapi/restruct/d;->s:I

    iput-wide v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->t:J

    iput p1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->l:I

    iput-boolean p2, p0, Lcom/autonavi/aps/amapapi/restruct/d;->n:Z

    return-void
.end method

.method private e()Ljava/lang/String;
    .locals 4

    .line 233
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->l:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/autonavi/aps/amapapi/restruct/d;->a:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/autonavi/aps/amapapi/restruct/d;->b:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/restruct/d;->a()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private f()Ljava/lang/String;
    .locals 3

    .line 241
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->l:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/autonavi/aps/amapapi/restruct/d;->h:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/autonavi/aps/amapapi/restruct/d;->i:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->j:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final a()J
    .locals 2

    iget v0, p0, Lcom/autonavi/aps/amapapi/restruct/d;->l:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_0

    iget-wide v0, p0, Lcom/autonavi/aps/amapapi/restruct/d;->e:J

    return-wide v0

    :cond_0
    iget v0, p0, Lcom/autonavi/aps/amapapi/restruct/d;->d:I

    int-to-long v0, v0

    return-wide v0
.end method

.method public final b()Ljava/lang/String;
    .locals 2

    iget v0, p0, Lcom/autonavi/aps/amapapi/restruct/d;->l:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-eq v0, v1, :cond_1

    const/4 v1, 0x5

    if-eq v0, v1, :cond_1

    const/4 v0, 0x0

    return-object v0

    .line 213
    :cond_0
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/d;->f()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 211
    :cond_1
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/d;->e()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final c()Ljava/lang/String;
    .locals 3

    .line 245
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/restruct/d;->b()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 246
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    iget-boolean v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->r:Z

    .line 248
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "#"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v0, ""

    return-object v0
.end method

.method protected final synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 10
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/restruct/d;->d()Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object v0

    return-object v0
.end method

.method protected final d()Lcom/autonavi/aps/amapapi/restruct/d;
    .locals 3

    .line 256
    new-instance v0, Lcom/autonavi/aps/amapapi/restruct/d;

    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->l:I

    iget-boolean v2, p0, Lcom/autonavi/aps/amapapi/restruct/d;->n:Z

    invoke-direct {v0, v1, v2}, Lcom/autonavi/aps/amapapi/restruct/d;-><init>(IZ)V

    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->a:I

    iput v1, v0, Lcom/autonavi/aps/amapapi/restruct/d;->a:I

    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->b:I

    iput v1, v0, Lcom/autonavi/aps/amapapi/restruct/d;->b:I

    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->c:I

    iput v1, v0, Lcom/autonavi/aps/amapapi/restruct/d;->c:I

    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->d:I

    iput v1, v0, Lcom/autonavi/aps/amapapi/restruct/d;->d:I

    iget-wide v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->e:J

    iput-wide v1, v0, Lcom/autonavi/aps/amapapi/restruct/d;->e:J

    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->f:I

    iput v1, v0, Lcom/autonavi/aps/amapapi/restruct/d;->f:I

    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->g:I

    iput v1, v0, Lcom/autonavi/aps/amapapi/restruct/d;->g:I

    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->h:I

    iput v1, v0, Lcom/autonavi/aps/amapapi/restruct/d;->h:I

    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->i:I

    iput v1, v0, Lcom/autonavi/aps/amapapi/restruct/d;->i:I

    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->j:I

    iput v1, v0, Lcom/autonavi/aps/amapapi/restruct/d;->j:I

    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->k:I

    iput v1, v0, Lcom/autonavi/aps/amapapi/restruct/d;->k:I

    iget-short v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->m:S

    iput-short v1, v0, Lcom/autonavi/aps/amapapi/restruct/d;->m:S

    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->o:I

    iput v1, v0, Lcom/autonavi/aps/amapapi/restruct/d;->o:I

    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->p:I

    iput v1, v0, Lcom/autonavi/aps/amapapi/restruct/d;->p:I

    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->q:I

    iput v1, v0, Lcom/autonavi/aps/amapapi/restruct/d;->q:I

    iget-boolean v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->r:Z

    iput-boolean v1, v0, Lcom/autonavi/aps/amapapi/restruct/d;->r:Z

    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->s:I

    iput v1, v0, Lcom/autonavi/aps/amapapi/restruct/d;->s:I

    iget-wide v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->t:J

    iput-wide v1, v0, Lcom/autonavi/aps/amapapi/restruct/d;->t:J

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 94
    :cond_0
    instance-of v1, p1, Lcom/autonavi/aps/amapapi/restruct/d;

    if-eqz v1, :cond_f

    .line 95
    check-cast p1, Lcom/autonavi/aps/amapapi/restruct/d;

    .line 96
    iget v1, p1, Lcom/autonavi/aps/amapapi/restruct/d;->l:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_d

    const/4 v3, 0x2

    if-eq v1, v3, :cond_a

    const/4 v3, 0x3

    if-eq v1, v3, :cond_7

    const/4 v3, 0x4

    if-eq v1, v3, :cond_4

    const/4 v3, 0x5

    if-eq v1, v3, :cond_1

    return v0

    :cond_1
    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->l:I

    if-eq v1, v3, :cond_2

    return v0

    .line 150
    :cond_2
    iget v1, p1, Lcom/autonavi/aps/amapapi/restruct/d;->c:I

    iget v3, p0, Lcom/autonavi/aps/amapapi/restruct/d;->c:I

    if-ne v1, v3, :cond_3

    iget-wide v3, p1, Lcom/autonavi/aps/amapapi/restruct/d;->e:J

    iget-wide v5, p0, Lcom/autonavi/aps/amapapi/restruct/d;->e:J

    cmp-long v1, v3, v5

    if-nez v1, :cond_3

    iget p1, p1, Lcom/autonavi/aps/amapapi/restruct/d;->q:I

    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->q:I

    if-ne p1, v1, :cond_3

    return v2

    :cond_3
    return v0

    :cond_4
    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->l:I

    if-eq v1, v3, :cond_5

    return v0

    .line 138
    :cond_5
    iget v1, p1, Lcom/autonavi/aps/amapapi/restruct/d;->c:I

    iget v3, p0, Lcom/autonavi/aps/amapapi/restruct/d;->c:I

    if-ne v1, v3, :cond_6

    iget v1, p1, Lcom/autonavi/aps/amapapi/restruct/d;->d:I

    iget v3, p0, Lcom/autonavi/aps/amapapi/restruct/d;->d:I

    if-ne v1, v3, :cond_6

    iget p1, p1, Lcom/autonavi/aps/amapapi/restruct/d;->b:I

    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->b:I

    if-ne p1, v1, :cond_6

    return v2

    :cond_6
    return v0

    :cond_7
    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->l:I

    if-eq v1, v3, :cond_8

    return v0

    .line 125
    :cond_8
    iget v1, p1, Lcom/autonavi/aps/amapapi/restruct/d;->c:I

    iget v3, p0, Lcom/autonavi/aps/amapapi/restruct/d;->c:I

    if-ne v1, v3, :cond_9

    iget v1, p1, Lcom/autonavi/aps/amapapi/restruct/d;->d:I

    iget v3, p0, Lcom/autonavi/aps/amapapi/restruct/d;->d:I

    if-ne v1, v3, :cond_9

    iget p1, p1, Lcom/autonavi/aps/amapapi/restruct/d;->b:I

    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->b:I

    if-ne p1, v1, :cond_9

    return v2

    :cond_9
    return v0

    :cond_a
    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->l:I

    if-eq v1, v3, :cond_b

    return v0

    .line 102
    :cond_b
    iget v1, p1, Lcom/autonavi/aps/amapapi/restruct/d;->j:I

    iget v3, p0, Lcom/autonavi/aps/amapapi/restruct/d;->j:I

    if-ne v1, v3, :cond_c

    iget v1, p1, Lcom/autonavi/aps/amapapi/restruct/d;->i:I

    iget v3, p0, Lcom/autonavi/aps/amapapi/restruct/d;->i:I

    if-ne v1, v3, :cond_c

    iget p1, p1, Lcom/autonavi/aps/amapapi/restruct/d;->h:I

    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->h:I

    if-ne p1, v1, :cond_c

    return v2

    :cond_c
    return v0

    :cond_d
    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->l:I

    if-eq v1, v2, :cond_e

    return v0

    .line 113
    :cond_e
    iget v1, p1, Lcom/autonavi/aps/amapapi/restruct/d;->c:I

    iget v3, p0, Lcom/autonavi/aps/amapapi/restruct/d;->c:I

    if-ne v1, v3, :cond_f

    iget v1, p1, Lcom/autonavi/aps/amapapi/restruct/d;->d:I

    iget v3, p0, Lcom/autonavi/aps/amapapi/restruct/d;->d:I

    if-ne v1, v3, :cond_f

    iget p1, p1, Lcom/autonavi/aps/amapapi/restruct/d;->b:I

    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->b:I

    if-ne p1, v1, :cond_f

    return v2

    :cond_f
    return v0
.end method

.method public final hashCode()I
    .locals 3

    iget v0, p0, Lcom/autonavi/aps/amapapi/restruct/d;->l:I

    .line 167
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->l:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->j:I

    .line 169
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    iget v2, p0, Lcom/autonavi/aps/amapapi/restruct/d;->i:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    iget v2, p0, Lcom/autonavi/aps/amapapi/restruct/d;->h:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    goto :goto_0

    :cond_0
    iget v1, p0, Lcom/autonavi/aps/amapapi/restruct/d;->c:I

    .line 171
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    iget v2, p0, Lcom/autonavi/aps/amapapi/restruct/d;->d:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    iget v2, p0, Lcom/autonavi/aps/amapapi/restruct/d;->b:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    :goto_0
    add-int/2addr v1, v2

    add-int/2addr v0, v1

    return v0
.end method

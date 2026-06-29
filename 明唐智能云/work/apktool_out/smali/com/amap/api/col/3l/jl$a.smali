.class public final Lcom/amap/api/col/3l/jl$a;
.super Ljava/lang/Object;
.source "CellCollector.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/jl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public a:B

.field public b:Ljava/lang/String;

.field public c:Lcom/amap/api/col/3l/kl;

.field public d:Lcom/amap/api/col/3l/kl;

.field public e:Lcom/amap/api/col/3l/kl;

.field public f:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/col/3l/kl;",
            ">;"
        }
    .end annotation
.end field

.field public g:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/col/3l/kl;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 218
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 247
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3l/jl$a;->f:Ljava/util/List;

    .line 252
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3l/jl$a;->g:Ljava/util/List;

    return-void
.end method

.method public static a(Lcom/amap/api/col/3l/kl;Lcom/amap/api/col/3l/kl;)Z
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p0, :cond_8

    if-nez p1, :cond_0

    goto/16 :goto_0

    .line 286
    :cond_0
    instance-of v2, p0, Lcom/amap/api/col/3l/kn;

    if-eqz v2, :cond_2

    instance-of v2, p1, Lcom/amap/api/col/3l/kn;

    if-eqz v2, :cond_2

    .line 287
    check-cast p0, Lcom/amap/api/col/3l/kn;

    .line 288
    check-cast p1, Lcom/amap/api/col/3l/kn;

    .line 289
    iget v2, p0, Lcom/amap/api/col/3l/kn;->j:I

    iget v3, p1, Lcom/amap/api/col/3l/kn;->j:I

    if-ne v2, v3, :cond_1

    iget p0, p0, Lcom/amap/api/col/3l/kn;->k:I

    iget p1, p1, Lcom/amap/api/col/3l/kn;->k:I

    if-ne p0, p1, :cond_1

    return v0

    :cond_1
    return v1

    .line 290
    :cond_2
    instance-of v2, p0, Lcom/amap/api/col/3l/km;

    if-eqz v2, :cond_4

    instance-of v2, p1, Lcom/amap/api/col/3l/km;

    if-eqz v2, :cond_4

    .line 291
    check-cast p0, Lcom/amap/api/col/3l/km;

    .line 292
    check-cast p1, Lcom/amap/api/col/3l/km;

    .line 293
    iget v2, p0, Lcom/amap/api/col/3l/km;->l:I

    iget v3, p1, Lcom/amap/api/col/3l/km;->l:I

    if-ne v2, v3, :cond_3

    iget v2, p0, Lcom/amap/api/col/3l/km;->k:I

    iget v3, p1, Lcom/amap/api/col/3l/km;->k:I

    if-ne v2, v3, :cond_3

    iget p0, p0, Lcom/amap/api/col/3l/km;->j:I

    iget p1, p1, Lcom/amap/api/col/3l/km;->j:I

    if-ne p0, p1, :cond_3

    return v0

    :cond_3
    return v1

    .line 294
    :cond_4
    instance-of v2, p0, Lcom/amap/api/col/3l/ko;

    if-eqz v2, :cond_6

    instance-of v2, p1, Lcom/amap/api/col/3l/ko;

    if-eqz v2, :cond_6

    .line 295
    check-cast p0, Lcom/amap/api/col/3l/ko;

    .line 296
    check-cast p1, Lcom/amap/api/col/3l/ko;

    .line 297
    iget v2, p0, Lcom/amap/api/col/3l/ko;->j:I

    iget v3, p1, Lcom/amap/api/col/3l/ko;->j:I

    if-ne v2, v3, :cond_5

    iget p0, p0, Lcom/amap/api/col/3l/ko;->k:I

    iget p1, p1, Lcom/amap/api/col/3l/ko;->k:I

    if-ne p0, p1, :cond_5

    return v0

    :cond_5
    return v1

    .line 298
    :cond_6
    instance-of v2, p0, Lcom/amap/api/col/3l/kp;

    if-eqz v2, :cond_7

    instance-of v2, p1, Lcom/amap/api/col/3l/kp;

    if-eqz v2, :cond_7

    .line 299
    check-cast p0, Lcom/amap/api/col/3l/kp;

    .line 300
    check-cast p1, Lcom/amap/api/col/3l/kp;

    .line 301
    iget v2, p0, Lcom/amap/api/col/3l/kp;->j:I

    iget v3, p1, Lcom/amap/api/col/3l/kp;->j:I

    if-ne v2, v3, :cond_7

    iget p0, p0, Lcom/amap/api/col/3l/kp;->k:I

    iget p1, p1, Lcom/amap/api/col/3l/kp;->k:I

    if-ne p0, p1, :cond_7

    return v0

    :cond_7
    return v1

    :cond_8
    :goto_0
    if-nez p0, :cond_9

    const/4 p0, 0x1

    goto :goto_1

    :cond_9
    const/4 p0, 0x0

    :goto_1
    if-nez p1, :cond_a

    const/4 p1, 0x1

    goto :goto_2

    :cond_a
    const/4 p1, 0x0

    :goto_2
    if-ne p0, p1, :cond_b

    return v0

    :cond_b
    return v1
.end method


# virtual methods
.method public final a()V
    .locals 1

    const/4 v0, 0x0

    .line 255
    iput-byte v0, p0, Lcom/amap/api/col/3l/jl$a;->a:B

    const-string v0, ""

    .line 256
    iput-object v0, p0, Lcom/amap/api/col/3l/jl$a;->b:Ljava/lang/String;

    const/4 v0, 0x0

    .line 257
    iput-object v0, p0, Lcom/amap/api/col/3l/jl$a;->c:Lcom/amap/api/col/3l/kl;

    .line 258
    iput-object v0, p0, Lcom/amap/api/col/3l/jl$a;->d:Lcom/amap/api/col/3l/kl;

    .line 259
    iput-object v0, p0, Lcom/amap/api/col/3l/jl$a;->e:Lcom/amap/api/col/3l/kl;

    .line 260
    iget-object v0, p0, Lcom/amap/api/col/3l/jl$a;->f:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 261
    iget-object v0, p0, Lcom/amap/api/col/3l/jl$a;->g:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public final a(BLjava/lang/String;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(B",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/amap/api/col/3l/kl;",
            ">;)V"
        }
    .end annotation

    .line 265
    invoke-virtual {p0}, Lcom/amap/api/col/3l/jl$a;->a()V

    .line 266
    iput-byte p1, p0, Lcom/amap/api/col/3l/jl$a;->a:B

    .line 267
    iput-object p2, p0, Lcom/amap/api/col/3l/jl$a;->b:Ljava/lang/String;

    if-eqz p3, :cond_2

    .line 269
    iget-object p1, p0, Lcom/amap/api/col/3l/jl$a;->f:Ljava/util/List;

    invoke-interface {p1, p3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 270
    iget-object p1, p0, Lcom/amap/api/col/3l/jl$a;->f:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/amap/api/col/3l/kl;

    .line 271
    iget-boolean p3, p2, Lcom/amap/api/col/3l/kl;->i:Z

    if-nez p3, :cond_1

    iget-boolean p3, p2, Lcom/amap/api/col/3l/kl;->h:Z

    if-eqz p3, :cond_1

    .line 272
    iput-object p2, p0, Lcom/amap/api/col/3l/jl$a;->d:Lcom/amap/api/col/3l/kl;

    goto :goto_0

    .line 273
    :cond_1
    iget-boolean p3, p2, Lcom/amap/api/col/3l/kl;->i:Z

    if-eqz p3, :cond_0

    iget-boolean p3, p2, Lcom/amap/api/col/3l/kl;->h:Z

    if-eqz p3, :cond_0

    .line 274
    iput-object p2, p0, Lcom/amap/api/col/3l/jl$a;->e:Lcom/amap/api/col/3l/kl;

    goto :goto_0

    .line 278
    :cond_2
    iget-object p1, p0, Lcom/amap/api/col/3l/jl$a;->d:Lcom/amap/api/col/3l/kl;

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/amap/api/col/3l/jl$a;->e:Lcom/amap/api/col/3l/kl;

    :cond_3
    iput-object p1, p0, Lcom/amap/api/col/3l/jl$a;->c:Lcom/amap/api/col/3l/kl;

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .line 308
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CellInfo{radio="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-byte v1, p0, Lcom/amap/api/col/3l/jl$a;->a:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", operator=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/amap/api/col/3l/jl$a;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, ", mainCell="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/amap/api/col/3l/jl$a;->c:Lcom/amap/api/col/3l/kl;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mainOldInterCell="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/amap/api/col/3l/jl$a;->d:Lcom/amap/api/col/3l/kl;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mainNewInterCell="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/amap/api/col/3l/jl$a;->e:Lcom/amap/api/col/3l/kl;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", cells="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/amap/api/col/3l/jl$a;->f:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", historyMainCellList="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/amap/api/col/3l/jl$a;->g:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.class public final Lcom/amap/api/col/3sl/lx;
.super Lcom/amap/api/col/3sl/ma;
.source "MobileUpdateStrategy.java"


# instance fields
.field private a:Ljava/lang/String;

.field private b:Landroid/content/Context;

.field private d:Z

.field private e:I

.field private f:I

.field private g:I


# direct methods
.method public constructor <init>(Landroid/content/Context;ZIILjava/lang/String;)V
    .locals 8

    .line 34
    invoke-direct {p0}, Lcom/amap/api/col/3sl/ma;-><init>()V

    const-string v0, "iKey"

    iput-object v0, p0, Lcom/amap/api/col/3sl/lx;->a:Ljava/lang/String;

    const/4 v0, 0x0

    iput v0, p0, Lcom/amap/api/col/3sl/lx;->g:I

    const/4 v7, 0x0

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move-object v6, p5

    .line 35
    invoke-direct/range {v1 .. v7}, Lcom/amap/api/col/3sl/lx;->a(Landroid/content/Context;ZIILjava/lang/String;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ZIILjava/lang/String;I)V
    .locals 1

    .line 39
    invoke-direct {p0}, Lcom/amap/api/col/3sl/ma;-><init>()V

    const-string v0, "iKey"

    iput-object v0, p0, Lcom/amap/api/col/3sl/lx;->a:Ljava/lang/String;

    const/4 v0, 0x0

    iput v0, p0, Lcom/amap/api/col/3sl/lx;->g:I

    .line 40
    invoke-direct/range {p0 .. p6}, Lcom/amap/api/col/3sl/lx;->a(Landroid/content/Context;ZIILjava/lang/String;I)V

    return-void
.end method

.method private a(Landroid/content/Context;ZIILjava/lang/String;I)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/lx;->b:Landroid/content/Context;

    iput-boolean p2, p0, Lcom/amap/api/col/3sl/lx;->d:Z

    iput p3, p0, Lcom/amap/api/col/3sl/lx;->e:I

    iput p4, p0, Lcom/amap/api/col/3sl/lx;->f:I

    iput-object p5, p0, Lcom/amap/api/col/3sl/lx;->a:Ljava/lang/String;

    iput p6, p0, Lcom/amap/api/col/3sl/lx;->g:I

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/lx;->b:Landroid/content/Context;

    .line 92
    invoke-static {v0}, Lcom/amap/api/col/3sl/il;->j(Landroid/content/Context;)I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/amap/api/col/3sl/lx;->e:I

    if-gtz v0, :cond_2

    :cond_0
    iget v0, p0, Lcom/amap/api/col/3sl/lx;->g:I

    const v1, 0x7fffffff

    if-lez v0, :cond_1

    if-ge v0, v1, :cond_1

    goto :goto_0

    :cond_1
    const v0, 0x7fffffff

    .line 102
    :cond_2
    :goto_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/lx;->c:Lcom/amap/api/col/3sl/ma;

    if-eqz v1, :cond_3

    .line 103
    iget-object v1, p0, Lcom/amap/api/col/3sl/lx;->c:Lcom/amap/api/col/3sl/ma;

    invoke-virtual {v1}, Lcom/amap/api/col/3sl/ma;->a()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    :cond_3
    return v0
.end method

.method public final a_(I)V
    .locals 5

    iget-object v0, p0, Lcom/amap/api/col/3sl/lx;->b:Landroid/content/Context;

    .line 110
    invoke-static {v0}, Lcom/amap/api/col/3sl/il;->j(Landroid/content/Context;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return-void

    .line 113
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-string v0, "yyyyMMdd"

    invoke-static {v2, v3, v0}, Lcom/amap/api/col/3sl/iu;->a(JLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/amap/api/col/3sl/lx;->b:Landroid/content/Context;

    iget-object v3, p0, Lcom/amap/api/col/3sl/lx;->a:Ljava/lang/String;

    .line 116
    invoke-static {v2, v3}, Lcom/amap/api/col/3sl/jv;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 117
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "\\|"

    .line 120
    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 121
    array-length v3, v2

    const/4 v4, 0x2

    if-ge v3, v4, :cond_1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    .line 125
    aget-object v3, v2, v3

    .line 127
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 128
    aget-object v1, v2, v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    add-int/2addr p1, v1

    goto :goto_1

    :cond_2
    :goto_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/lx;->b:Landroid/content/Context;

    iget-object v2, p0, Lcom/amap/api/col/3sl/lx;->a:Ljava/lang/String;

    .line 122
    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/jv;->b(Landroid/content/Context;Ljava/lang/String;)V

    :cond_3
    :goto_1
    iget-object v1, p0, Lcom/amap/api/col/3sl/lx;->b:Landroid/content/Context;

    iget-object v2, p0, Lcom/amap/api/col/3sl/lx;->a:Ljava/lang/String;

    .line 136
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "|"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, v2, p1}, Lcom/amap/api/col/3sl/jv;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected final c()Z
    .locals 7

    iget-object v0, p0, Lcom/amap/api/col/3sl/lx;->b:Landroid/content/Context;

    .line 54
    invoke-static {v0}, Lcom/amap/api/col/3sl/il;->j(Landroid/content/Context;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/lx;->d:Z

    const/4 v2, 0x0

    if-nez v0, :cond_1

    return v2

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/lx;->b:Landroid/content/Context;

    iget-object v3, p0, Lcom/amap/api/col/3sl/lx;->a:Ljava/lang/String;

    .line 61
    invoke-static {v0, v3}, Lcom/amap/api/col/3sl/jv;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 62
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    return v1

    :cond_2
    const-string v3, "\\|"

    .line 65
    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 66
    array-length v3, v0

    const/4 v4, 0x2

    if-ge v3, v4, :cond_3

    goto :goto_0

    .line 70
    :cond_3
    aget-object v3, v0, v2

    .line 71
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-string v6, "yyyyMMdd"

    invoke-static {v4, v5, v6}, Lcom/amap/api/col/3sl/iu;->a(JLjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 73
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 74
    aget-object v0, v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iget v3, p0, Lcom/amap/api/col/3sl/lx;->f:I

    if-lt v0, v3, :cond_4

    return v2

    :cond_4
    return v1

    :cond_5
    :goto_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/lx;->b:Landroid/content/Context;

    iget-object v2, p0, Lcom/amap/api/col/3sl/lx;->a:Ljava/lang/String;

    .line 67
    invoke-static {v0, v2}, Lcom/amap/api/col/3sl/jv;->b(Landroid/content/Context;Ljava/lang/String;)V

    return v1
.end method

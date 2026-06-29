.class public Lc/t/m/g/o8;
.super Ljava/lang/Object;
.source "TML"


# static fields
.field public static final V:Lc/t/m/g/o8;


# instance fields
.field public A:I

.field public B:I

.field public C:I

.field public D:I

.field public E:I

.field public F:I

.field public G:I

.field public H:I

.field public I:I

.field public J:I

.field public K:I

.field public L:I

.field public M:I

.field public N:I

.field public O:I

.field public P:I

.field public Q:I

.field public R:I

.field public S:I

.field public T:I

.field public U:I

.field public a:Landroid/content/SharedPreferences;

.field public b:J

.field public c:J

.field public d:J

.field public e:J

.field public f:I

.field public g:I

.field public h:I

.field public i:I

.field public j:I

.field public k:I

.field public l:I

.field public m:I

.field public n:I

.field public o:I

.field public p:I

.field public q:I

.field public r:I

.field public s:I

.field public t:I

.field public u:I

.field public v:I

.field public w:I

.field public x:I

.field public y:I

.field public z:I


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lc/t/m/g/o8;

    invoke-direct {v0}, Lc/t/m/g/o8;-><init>()V

    sput-object v0, Lc/t/m/g/o8;->V:Lc/t/m/g/o8;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x7530

    .line 7
    iput-wide v0, p0, Lc/t/m/g/o8;->b:J

    const-wide/32 v0, 0x4d3f6400

    .line 8
    iput-wide v0, p0, Lc/t/m/g/o8;->c:J

    const/4 v0, 0x0

    .line 13
    iput v0, p0, Lc/t/m/g/o8;->f:I

    iput v0, p0, Lc/t/m/g/o8;->g:I

    .line 14
    iput v0, p0, Lc/t/m/g/o8;->h:I

    iput v0, p0, Lc/t/m/g/o8;->i:I

    iput v0, p0, Lc/t/m/g/o8;->j:I

    iput v0, p0, Lc/t/m/g/o8;->k:I

    iput v0, p0, Lc/t/m/g/o8;->l:I

    iput v0, p0, Lc/t/m/g/o8;->m:I

    iput v0, p0, Lc/t/m/g/o8;->n:I

    iput v0, p0, Lc/t/m/g/o8;->o:I

    .line 15
    iput v0, p0, Lc/t/m/g/o8;->p:I

    iput v0, p0, Lc/t/m/g/o8;->q:I

    iput v0, p0, Lc/t/m/g/o8;->r:I

    iput v0, p0, Lc/t/m/g/o8;->s:I

    iput v0, p0, Lc/t/m/g/o8;->t:I

    iput v0, p0, Lc/t/m/g/o8;->u:I

    iput v0, p0, Lc/t/m/g/o8;->v:I

    iput v0, p0, Lc/t/m/g/o8;->w:I

    iput v0, p0, Lc/t/m/g/o8;->x:I

    iput v0, p0, Lc/t/m/g/o8;->y:I

    .line 16
    iput v0, p0, Lc/t/m/g/o8;->z:I

    iput v0, p0, Lc/t/m/g/o8;->A:I

    iput v0, p0, Lc/t/m/g/o8;->B:I

    iput v0, p0, Lc/t/m/g/o8;->C:I

    iput v0, p0, Lc/t/m/g/o8;->D:I

    iput v0, p0, Lc/t/m/g/o8;->E:I

    .line 17
    iput v0, p0, Lc/t/m/g/o8;->F:I

    iput v0, p0, Lc/t/m/g/o8;->G:I

    iput v0, p0, Lc/t/m/g/o8;->H:I

    iput v0, p0, Lc/t/m/g/o8;->I:I

    .line 18
    iput v0, p0, Lc/t/m/g/o8;->J:I

    iput v0, p0, Lc/t/m/g/o8;->K:I

    .line 19
    iput v0, p0, Lc/t/m/g/o8;->L:I

    iput v0, p0, Lc/t/m/g/o8;->M:I

    iput v0, p0, Lc/t/m/g/o8;->N:I

    iput v0, p0, Lc/t/m/g/o8;->O:I

    iput v0, p0, Lc/t/m/g/o8;->P:I

    .line 20
    iput v0, p0, Lc/t/m/g/o8;->Q:I

    iput v0, p0, Lc/t/m/g/o8;->R:I

    iput v0, p0, Lc/t/m/g/o8;->S:I

    iput v0, p0, Lc/t/m/g/o8;->T:I

    .line 21
    iput v0, p0, Lc/t/m/g/o8;->U:I

    return-void
.end method

.method public static a()Lc/t/m/g/o8;
    .locals 1

    .line 1
    sget-object v0, Lc/t/m/g/o8;->V:Lc/t/m/g/o8;

    return-object v0
.end method


# virtual methods
.method public a(Lc/t/m/g/v7;ILjava/lang/String;JJ)V
    .locals 8

    const-string v0, "single"

    .line 2
    :try_start_0
    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    .line 3
    iget p3, p0, Lc/t/m/g/o8;->f:I

    add-int/2addr p3, v2

    iput p3, p0, Lc/t/m/g/o8;->f:I

    goto :goto_0

    :cond_0
    const-string v1, "continue"

    .line 4
    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    .line 5
    iget p3, p0, Lc/t/m/g/o8;->g:I

    add-int/2addr p3, v2

    iput p3, p0, Lc/t/m/g/o8;->g:I

    .line 8
    :cond_1
    :goto_0
    invoke-virtual {p1}, Lc/t/m/g/v7;->getProvider()Ljava/lang/String;

    move-result-object p3

    .line 9
    invoke-virtual {p3}, Ljava/lang/String;->hashCode()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v3, "cache"

    const-string v4, "rtk"

    const-string v5, "gps"

    const-string v6, "coarse"

    const-string v7, "beidou"

    sparse-switch v1, :sswitch_data_0

    goto :goto_1

    :sswitch_0
    :try_start_1
    const-string v1, "network"

    invoke-virtual {p3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    .line 38
    iget p3, p0, Lc/t/m/g/o8;->i:I

    add-int/2addr p3, v2

    iput p3, p0, Lc/t/m/g/o8;->i:I

    goto :goto_2

    .line 9
    :sswitch_1
    invoke-virtual {p3, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    .line 33
    iget p3, p0, Lc/t/m/g/o8;->n:I

    add-int/2addr p3, v2

    iput p3, p0, Lc/t/m/g/o8;->n:I

    goto :goto_2

    .line 9
    :sswitch_2
    invoke-virtual {p3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    .line 37
    iget p3, p0, Lc/t/m/g/o8;->k:I

    add-int/2addr p3, v2

    iput p3, p0, Lc/t/m/g/o8;->k:I

    goto :goto_2

    .line 9
    :sswitch_3
    invoke-virtual {p3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    .line 39
    iget p3, p0, Lc/t/m/g/o8;->h:I

    add-int/2addr p3, v2

    iput p3, p0, Lc/t/m/g/o8;->h:I

    goto :goto_2

    .line 9
    :sswitch_4
    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    .line 35
    iget p3, p0, Lc/t/m/g/o8;->l:I

    add-int/2addr p3, v2

    iput p3, p0, Lc/t/m/g/o8;->l:I

    goto :goto_2

    .line 9
    :sswitch_5
    invoke-virtual {p3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    .line 34
    iget p3, p0, Lc/t/m/g/o8;->m:I

    add-int/2addr p3, v2

    iput p3, p0, Lc/t/m/g/o8;->m:I

    goto :goto_2

    .line 9
    :sswitch_6
    invoke-virtual {p3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    .line 36
    iget p3, p0, Lc/t/m/g/o8;->j:I

    add-int/2addr p3, v2

    iput p3, p0, Lc/t/m/g/o8;->j:I

    goto :goto_2

    .line 32
    :cond_2
    :goto_1
    iget p3, p0, Lc/t/m/g/o8;->o:I

    add-int/2addr p3, v2

    .line 60
    iput p3, p0, Lc/t/m/g/o8;->o:I

    .line 63
    :goto_2
    invoke-virtual {p1}, Lc/t/m/g/v7;->getSourceProvider()Ljava/lang/String;

    move-result-object p3

    .line 64
    invoke-virtual {p3}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_1

    goto/16 :goto_3

    :sswitch_7
    invoke-virtual {p3, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3

    .line 99
    iget p3, p0, Lc/t/m/g/o8;->s:I

    add-int/2addr p3, v2

    iput p3, p0, Lc/t/m/g/o8;->s:I

    goto/16 :goto_4

    .line 64
    :sswitch_8
    const-string v0, "wifi"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3

    .line 101
    iget p3, p0, Lc/t/m/g/o8;->q:I

    add-int/2addr p3, v2

    iput p3, p0, Lc/t/m/g/o8;->q:I

    goto :goto_4

    .line 64
    :sswitch_9
    const-string v0, "fake"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3

    .line 98
    iget p3, p0, Lc/t/m/g/o8;->t:I

    add-int/2addr p3, v2

    iput p3, p0, Lc/t/m/g/o8;->t:I

    goto :goto_4

    .line 64
    :sswitch_a
    const-string v0, "cell"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3

    .line 100
    iget p3, p0, Lc/t/m/g/o8;->r:I

    add-int/2addr p3, v2

    iput p3, p0, Lc/t/m/g/o8;->r:I

    goto :goto_4

    .line 64
    :sswitch_b
    invoke-virtual {p3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3

    .line 96
    iget p3, p0, Lc/t/m/g/o8;->v:I

    add-int/2addr p3, v2

    iput p3, p0, Lc/t/m/g/o8;->v:I

    goto :goto_4

    .line 64
    :sswitch_c
    invoke-virtual {p3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3

    .line 102
    iget p3, p0, Lc/t/m/g/o8;->p:I

    add-int/2addr p3, v2

    iput p3, p0, Lc/t/m/g/o8;->p:I

    goto :goto_4

    .line 64
    :sswitch_d
    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3

    .line 95
    iget p3, p0, Lc/t/m/g/o8;->w:I

    add-int/2addr p3, v2

    iput p3, p0, Lc/t/m/g/o8;->w:I

    goto :goto_4

    .line 64
    :sswitch_e
    invoke-virtual {p3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3

    .line 94
    iget p3, p0, Lc/t/m/g/o8;->x:I

    add-int/2addr p3, v2

    iput p3, p0, Lc/t/m/g/o8;->x:I

    goto :goto_4

    .line 64
    :sswitch_f
    invoke-virtual {p3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3

    .line 97
    iget p3, p0, Lc/t/m/g/o8;->u:I

    add-int/2addr p3, v2

    iput p3, p0, Lc/t/m/g/o8;->u:I

    goto :goto_4

    .line 93
    :cond_3
    :goto_3
    iget p3, p0, Lc/t/m/g/o8;->y:I

    add-int/2addr p3, v2

    .line 129
    iput p3, p0, Lc/t/m/g/o8;->y:I

    .line 132
    :goto_4
    invoke-virtual {p1}, Lc/t/m/g/v7;->getLatitude()D

    move-result-wide v0

    invoke-virtual {p1}, Lc/t/m/g/v7;->getLongitude()D

    move-result-wide v3

    if-nez p2, :cond_5

    const-wide/16 p2, 0x0

    cmpl-double v5, v0, p2

    if-eqz v5, :cond_4

    cmpl-double v0, v3, p2

    if-nez v0, :cond_9

    .line 135
    :cond_4
    iget p2, p0, Lc/t/m/g/o8;->J:I

    add-int/2addr p2, v2

    iput p2, p0, Lc/t/m/g/o8;->J:I

    goto :goto_5

    :cond_5
    const/4 p3, 0x2

    if-ne p2, p3, :cond_6

    .line 137
    iget p2, p0, Lc/t/m/g/o8;->F:I

    add-int/2addr p2, v2

    iput p2, p0, Lc/t/m/g/o8;->F:I

    goto :goto_5

    :cond_6
    if-ne p2, v2, :cond_7

    .line 139
    iget p2, p0, Lc/t/m/g/o8;->G:I

    add-int/2addr p2, v2

    iput p2, p0, Lc/t/m/g/o8;->G:I

    goto :goto_5

    :cond_7
    const/16 p3, 0x194

    if-ne p2, p3, :cond_8

    .line 141
    iget p2, p0, Lc/t/m/g/o8;->H:I

    add-int/2addr p2, v2

    iput p2, p0, Lc/t/m/g/o8;->H:I

    goto :goto_5

    .line 142
    :cond_8
    iget p2, p0, Lc/t/m/g/o8;->I:I

    add-int/2addr p2, v2

    iput p2, p0, Lc/t/m/g/o8;->I:I

    .line 144
    :cond_9
    :goto_5
    invoke-virtual {p1}, Lc/t/m/g/v7;->getAccuracy()F

    move-result p1

    const/4 p2, 0x0

    const/high16 p3, 0x41f00000    # 30.0f

    cmpg-float p2, p2, p1

    if-gtz p2, :cond_a

    cmpg-float p2, p1, p3

    if-gtz p2, :cond_a

    .line 145
    iget p1, p0, Lc/t/m/g/o8;->z:I

    add-int/2addr p1, v2

    iput p1, p0, Lc/t/m/g/o8;->z:I

    goto :goto_6

    :cond_a
    const/high16 p2, 0x42c80000    # 100.0f

    cmpg-float p3, p3, p1

    if-gez p3, :cond_b

    cmpg-float p3, p1, p2

    if-gtz p3, :cond_b

    .line 146
    iget p1, p0, Lc/t/m/g/o8;->A:I

    add-int/2addr p1, v2

    iput p1, p0, Lc/t/m/g/o8;->A:I

    goto :goto_6

    :cond_b
    const/high16 p3, 0x43fa0000    # 500.0f

    cmpg-float p2, p2, p1

    if-gez p2, :cond_c

    cmpg-float p2, p1, p3

    if-gtz p2, :cond_c

    .line 147
    iget p1, p0, Lc/t/m/g/o8;->B:I

    add-int/2addr p1, v2

    iput p1, p0, Lc/t/m/g/o8;->B:I

    goto :goto_6

    :cond_c
    const/high16 p2, 0x447a0000    # 1000.0f

    cmpg-float p3, p3, p1

    if-gez p3, :cond_d

    cmpg-float p3, p1, p2

    if-gtz p3, :cond_d

    .line 148
    iget p1, p0, Lc/t/m/g/o8;->C:I

    add-int/2addr p1, v2

    iput p1, p0, Lc/t/m/g/o8;->C:I

    goto :goto_6

    :cond_d
    cmpg-float p2, p2, p1

    if-gez p2, :cond_e

    const p2, 0x459c4000    # 5000.0f

    cmpg-float p1, p1, p2

    if-gtz p1, :cond_e

    .line 149
    iget p1, p0, Lc/t/m/g/o8;->D:I

    add-int/2addr p1, v2

    iput p1, p0, Lc/t/m/g/o8;->D:I

    goto :goto_6

    .line 150
    :cond_e
    iget p1, p0, Lc/t/m/g/o8;->E:I

    add-int/2addr p1, v2

    iput p1, p0, Lc/t/m/g/o8;->E:I

    :goto_6
    const-wide/16 p1, 0x0

    cmp-long p3, p4, p1

    if-eqz p3, :cond_f

    .line 152
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    sub-long/2addr p1, p4

    const-wide/16 p3, 0x1388

    add-long/2addr p6, p3

    cmp-long p3, p1, p6

    if-lez p3, :cond_f

    .line 153
    iget p1, p0, Lc/t/m/g/o8;->K:I

    add-int/2addr p1, v2

    iput p1, p0, Lc/t/m/g/o8;->K:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 156
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p2

    if-eqz p2, :cond_f

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Statistics callback information failed:"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Statistics"

    invoke-static {p2, p1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_f
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x53048cfc -> :sswitch_6
        -0x50c63751 -> :sswitch_5
        -0x35c77bb8 -> :sswitch_4
        0x190aa -> :sswitch_3
        0x1ba69 -> :sswitch_2
        0x5a0af82 -> :sswitch_1
        0x6de15a2e -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        -0x53048cfc -> :sswitch_f
        -0x50c63751 -> :sswitch_e
        -0x35c77bb8 -> :sswitch_d
        0x190aa -> :sswitch_c
        0x1ba69 -> :sswitch_b
        0x2e8962 -> :sswitch_a
        0x2fd755 -> :sswitch_9
        0x37af15 -> :sswitch_8
        0x5a0af82 -> :sswitch_7
    .end sparse-switch
.end method

.method public b()Z
    .locals 12

    const-string v0, "app_install_time"

    const-string v1, "Statistics"

    const-string v2, "install time from sp:"

    const/4 v3, 0x0

    .line 1
    :try_start_0
    iget-object v4, p0, Lc/t/m/g/o8;->a:Landroid/content/SharedPreferences;

    if-nez v4, :cond_0

    const-string v4, "LocationSDK"

    .line 2
    invoke-static {v4}, Lc/t/m/g/f5;->a(Ljava/lang/String;)Landroid/content/SharedPreferences;

    move-result-object v4

    iput-object v4, p0, Lc/t/m/g/o8;->a:Landroid/content/SharedPreferences;

    .line 4
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 5
    iget-wide v6, p0, Lc/t/m/g/o8;->d:J

    const-wide/16 v8, 0x0

    cmp-long v10, v6, v8

    if-nez v10, :cond_3

    .line 6
    iget-object v6, p0, Lc/t/m/g/o8;->a:Landroid/content/SharedPreferences;

    invoke-interface {v6, v0, v8, v9}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v6

    .line 7
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v10

    if-eqz v10, :cond_1

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    cmp-long v2, v6, v8

    if-nez v2, :cond_2

    .line 9
    iget-object v2, p0, Lc/t/m/g/o8;->a:Landroid/content/SharedPreferences;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-static {v2, v0, v6}, Lc/t/m/g/f5;->b(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/Object;)V

    .line 10
    iput-wide v4, p0, Lc/t/m/g/o8;->d:J

    goto :goto_0

    .line 12
    :cond_2
    iput-wide v6, p0, Lc/t/m/g/o8;->d:J

    .line 15
    :cond_3
    :goto_0
    invoke-static {}, Lc/t/m/g/r0;->b()Lc/t/m/g/r0;

    move-result-object v0

    const-string v2, "start_statistics_percentage"

    invoke-virtual {v0, v2}, Lc/t/m/g/r0;->c(Ljava/lang/String;)I

    move-result v0

    .line 16
    iget-wide v6, p0, Lc/t/m/g/o8;->d:J

    const-wide/16 v8, 0x64

    rem-long v8, v6, v8

    int-to-long v10, v0

    cmp-long v0, v8, v10

    if-gez v0, :cond_4

    sub-long/2addr v4, v6

    iget-wide v0, p0, Lc/t/m/g/o8;->c:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmp-long v2, v4, v0

    if-gez v2, :cond_4

    const/4 v0, 0x1

    return v0

    :cond_4
    return v3

    :catchall_0
    move-exception v0

    .line 18
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_5

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "get appInstallTime failed:"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    return v3
.end method

.method public c()V
    .locals 1

    const/4 v0, 0x0

    .line 1
    iput v0, p0, Lc/t/m/g/o8;->f:I

    iput v0, p0, Lc/t/m/g/o8;->g:I

    .line 2
    iput v0, p0, Lc/t/m/g/o8;->h:I

    iput v0, p0, Lc/t/m/g/o8;->i:I

    iput v0, p0, Lc/t/m/g/o8;->j:I

    iput v0, p0, Lc/t/m/g/o8;->k:I

    iput v0, p0, Lc/t/m/g/o8;->l:I

    iput v0, p0, Lc/t/m/g/o8;->m:I

    iput v0, p0, Lc/t/m/g/o8;->n:I

    iput v0, p0, Lc/t/m/g/o8;->o:I

    .line 3
    iput v0, p0, Lc/t/m/g/o8;->p:I

    iput v0, p0, Lc/t/m/g/o8;->q:I

    iput v0, p0, Lc/t/m/g/o8;->r:I

    iput v0, p0, Lc/t/m/g/o8;->s:I

    iput v0, p0, Lc/t/m/g/o8;->t:I

    iput v0, p0, Lc/t/m/g/o8;->u:I

    iput v0, p0, Lc/t/m/g/o8;->v:I

    iput v0, p0, Lc/t/m/g/o8;->w:I

    iput v0, p0, Lc/t/m/g/o8;->x:I

    iput v0, p0, Lc/t/m/g/o8;->y:I

    .line 4
    iput v0, p0, Lc/t/m/g/o8;->z:I

    iput v0, p0, Lc/t/m/g/o8;->A:I

    iput v0, p0, Lc/t/m/g/o8;->B:I

    iput v0, p0, Lc/t/m/g/o8;->C:I

    iput v0, p0, Lc/t/m/g/o8;->D:I

    iput v0, p0, Lc/t/m/g/o8;->E:I

    .line 5
    iput v0, p0, Lc/t/m/g/o8;->F:I

    iput v0, p0, Lc/t/m/g/o8;->G:I

    iput v0, p0, Lc/t/m/g/o8;->H:I

    iput v0, p0, Lc/t/m/g/o8;->I:I

    .line 6
    iput v0, p0, Lc/t/m/g/o8;->J:I

    iput v0, p0, Lc/t/m/g/o8;->K:I

    .line 7
    iput v0, p0, Lc/t/m/g/o8;->L:I

    iput v0, p0, Lc/t/m/g/o8;->M:I

    iput v0, p0, Lc/t/m/g/o8;->N:I

    iput v0, p0, Lc/t/m/g/o8;->O:I

    iput v0, p0, Lc/t/m/g/o8;->P:I

    .line 8
    iput v0, p0, Lc/t/m/g/o8;->Q:I

    iput v0, p0, Lc/t/m/g/o8;->R:I

    iput v0, p0, Lc/t/m/g/o8;->S:I

    iput v0, p0, Lc/t/m/g/o8;->T:I

    .line 9
    iput v0, p0, Lc/t/m/g/o8;->U:I

    return-void
.end method

.method public d()V
    .locals 11

    .line 1
    iget v0, p0, Lc/t/m/g/o8;->f:I

    if-nez v0, :cond_0

    iget v0, p0, Lc/t/m/g/o8;->g:I

    if-nez v0, :cond_0

    return-void

    .line 2
    :cond_0
    invoke-static {}, Lc/t/m/g/f8;->f()Z

    move-result v0

    const-string v1, "Statistics"

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "callback,sig:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lc/t/m/g/o8;->f:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ",con:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lc/t/m/g/o8;->g:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lc/t/m/g/f8;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_1
    invoke-static {}, Lc/t/m/g/f8;->f()Z

    move-result v0

    const-string v2, ",coa:"

    const-string v3, ",sig:"

    const-string v4, ",rtk:"

    const-string v5, ",bd:"

    const-string v6, ",cache:"

    const-string v7, ",net:"

    const-string v8, ",oth:"

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v9, "provider,gps:"

    invoke-direct {v0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v9, p0, Lc/t/m/g/o8;->h:I

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, p0, Lc/t/m/g/o8;->i:I

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, p0, Lc/t/m/g/o8;->n:I

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, p0, Lc/t/m/g/o8;->j:I

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, p0, Lc/t/m/g/o8;->k:I

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, p0, Lc/t/m/g/o8;->l:I

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, p0, Lc/t/m/g/o8;->m:I

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, p0, Lc/t/m/g/o8;->o:I

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lc/t/m/g/f8;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 4
    :cond_2
    invoke-static {}, Lc/t/m/g/f8;->f()Z

    move-result v0

    const-string v9, ",cell:"

    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v10, "source,gps:"

    invoke-direct {v0, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v10, p0, Lc/t/m/g/o8;->p:I

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, ",wifi:"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v10, p0, Lc/t/m/g/o8;->q:I

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v10, p0, Lc/t/m/g/o8;->r:I

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, p0, Lc/t/m/g/o8;->s:I

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ",fake:"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, p0, Lc/t/m/g/o8;->t:I

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lc/t/m/g/o8;->u:I

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lc/t/m/g/o8;->v:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lc/t/m/g/o8;->w:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lc/t/m/g/o8;->x:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lc/t/m/g/o8;->y:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lc/t/m/g/f8;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    :cond_3
    invoke-static {}, Lc/t/m/g/f8;->f()Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "acc,0_30:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lc/t/m/g/o8;->z:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ",30_100:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lc/t/m/g/o8;->A:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ",100_500:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lc/t/m/g/o8;->B:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ",500_1k:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lc/t/m/g/o8;->C:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ",1k_5k:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lc/t/m/g/o8;->D:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ",5k_:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lc/t/m/g/o8;->E:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lc/t/m/g/f8;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    :cond_4
    invoke-static {}, Lc/t/m/g/f8;->f()Z

    move-result v0

    const-string v2, ",gps:"

    if-eqz v0, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "preJs,wifi:"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lc/t/m/g/o8;->L:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lc/t/m/g/o8;->M:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lc/t/m/g/o8;->N:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ",check:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lc/t/m/g/o8;->O:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ",wifiDis:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lc/t/m/g/o8;->P:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lc/t/m/g/f8;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 7
    :cond_5
    invoke-static {}, Lc/t/m/g/f8;->f()Z

    move-result v0

    if-eqz v0, :cond_6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "req,wifi:"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lc/t/m/g/o8;->Q:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ",wlan:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lc/t/m/g/o8;->R:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lc/t/m/g/o8;->S:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lc/t/m/g/o8;->T:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lc/t/m/g/f8;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 8
    :cond_6
    invoke-static {}, Lc/t/m/g/f8;->f()Z

    move-result v0

    if-eqz v0, :cond_7

    iget v0, p0, Lc/t/m/g/o8;->F:I

    iget v2, p0, Lc/t/m/g/o8;->G:I

    add-int/2addr v0, v2

    iget v2, p0, Lc/t/m/g/o8;->H:I

    add-int/2addr v0, v2

    iget v2, p0, Lc/t/m/g/o8;->I:I

    add-int/2addr v0, v2

    if-lez v0, :cond_7

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "fail,badJs:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lc/t/m/g/o8;->F:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lc/t/m/g/o8;->G:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ",un:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lc/t/m/g/o8;->H:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lc/t/m/g/o8;->I:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lc/t/m/g/f8;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 9
    :cond_7
    invoke-static {}, Lc/t/m/g/f8;->f()Z

    move-result v0

    if-eqz v0, :cond_8

    iget v0, p0, Lc/t/m/g/o8;->J:I

    if-lez v0, :cond_8

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "illegalLoc:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lc/t/m/g/o8;->J:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lc/t/m/g/f8;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 10
    :cond_8
    invoke-static {}, Lc/t/m/g/f8;->f()Z

    move-result v0

    if-eqz v0, :cond_9

    iget v0, p0, Lc/t/m/g/o8;->K:I

    if-lez v0, :cond_9

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "timeOutCall:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lc/t/m/g/o8;->K:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lc/t/m/g/f8;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 11
    :cond_9
    invoke-static {}, Lc/t/m/g/f8;->f()Z

    move-result v0

    if-eqz v0, :cond_a

    iget v0, p0, Lc/t/m/g/o8;->U:I

    if-lez v0, :cond_a

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "outdoorCount:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lc/t/m/g/o8;->U:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lc/t/m/g/f8;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 12
    :cond_a
    invoke-virtual {p0}, Lc/t/m/g/o8;->c()V

    return-void
.end method

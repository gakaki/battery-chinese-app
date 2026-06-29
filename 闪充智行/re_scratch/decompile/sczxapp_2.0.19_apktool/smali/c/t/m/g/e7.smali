.class public Lc/t/m/g/e7;
.super Lc/t/m/g/j2;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lc/t/m/g/e7$a;
    }
.end annotation


# instance fields
.field public a:Lc/t/m/g/e7$a;

.field public b:I

.field public c:I

.field public d:I

.field public e:I

.field public f:J

.field public g:I

.field public h:I

.field public i:I

.field public j:I

.field public k:I

.field public l:I

.field public m:I

.field public n:I

.field public o:Z

.field public p:J

.field public q:J

.field public r:Z

.field public s:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lc/t/m/g/e7;",
            ">;"
        }
    .end annotation
.end field

.field public t:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public u:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public v:[J


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 1
    invoke-direct {p0}, Lc/t/m/g/j2;-><init>()V

    .line 2
    sget-object v0, Lc/t/m/g/e7$a;->a:Lc/t/m/g/e7$a;

    iput-object v0, p0, Lc/t/m/g/e7;->a:Lc/t/m/g/e7$a;

    const/16 v0, 0x1cc

    .line 3
    iput v0, p0, Lc/t/m/g/e7;->b:I

    const/4 v0, 0x0

    iput v0, p0, Lc/t/m/g/e7;->c:I

    iput v0, p0, Lc/t/m/g/e7;->d:I

    iput v0, p0, Lc/t/m/g/e7;->e:I

    const-wide/16 v1, 0x0

    .line 4
    iput-wide v1, p0, Lc/t/m/g/e7;->f:J

    .line 5
    iput v0, p0, Lc/t/m/g/e7;->g:I

    const/16 v1, -0x58

    .line 6
    iput v1, p0, Lc/t/m/g/e7;->h:I

    .line 8
    iput v0, p0, Lc/t/m/g/e7;->i:I

    .line 9
    iput v0, p0, Lc/t/m/g/e7;->j:I

    .line 10
    iput v0, p0, Lc/t/m/g/e7;->k:I

    const v1, 0x7fffffff

    .line 12
    iput v1, p0, Lc/t/m/g/e7;->l:I

    iput v1, p0, Lc/t/m/g/e7;->m:I

    const/16 v1, 0x8

    .line 410
    new-array v1, v1, [J

    fill-array-data v1, :array_0

    iput-object v1, p0, Lc/t/m/g/e7;->v:[J

    .line 411
    iput-boolean v0, p0, Lc/t/m/g/e7;->r:Z

    .line 412
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lc/t/m/g/e7;->p:J

    .line 413
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lc/t/m/g/e7;->q:J

    .line 414
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lc/t/m/g/e7;->t:Ljava/util/Set;

    .line 415
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lc/t/m/g/e7;->u:Ljava/util/Set;

    return-void

    nop

    :array_0
    .array-data 8
        0xffff
        0xfffffff
        0x7fffffff
        0x3040101
        0x8
        0xa
        0x21
        0x0
    .end array-data
.end method

.method public static a(I)I
    .locals 1

    const/16 v0, -0x28

    if-lt p0, v0, :cond_0

    const/16 v0, 0x28

    if-gt p0, v0, :cond_0

    return p0

    :cond_0
    const/4 p0, -0x1

    return p0
.end method

.method public static a(Landroid/telephony/CellIdentityNr;)I
    .locals 6

    const-string v0, "TxCellInfo"

    const-string v1, "getHwTac "

    const v2, 0x7fffffff

    if-nez p0, :cond_0

    return v2

    .line 239
    :cond_0
    invoke-static {p0}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/telephony/CellIdentityNr;)I

    move-result v3

    if-ltz v3, :cond_1

    if-ne v3, v2, :cond_2

    .line 242
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v4, "getHwTac"

    const/4 v5, 0x0

    :try_start_1
    invoke-virtual {v2, v4, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 244
    invoke-virtual {v2, p0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_2

    .line 246
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 247
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lc/t/m/g/u4;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_2
    return v3

    :catchall_0
    const-string p0, "getHwTac failed"

    .line 251
    invoke-static {v0, p0}, Lc/t/m/g/u4;->c(Ljava/lang/String;Ljava/lang/String;)V

    return v3
.end method

.method public static a(Lc/t/m/g/e7$a;I)I
    .locals 2

    .line 252
    sget-object v0, Lc/t/m/g/e7$a;->f:Lc/t/m/g/e7$a;

    const/4 v1, -0x1

    if-ne p0, v0, :cond_1

    const/16 p0, -0x9c

    if-lt p1, p0, :cond_0

    const/16 p0, -0x2c

    if-gt p1, p0, :cond_0

    goto :goto_0

    :cond_0
    return v1

    :cond_1
    const/16 p0, -0x8c

    if-lt p1, p0, :cond_2

    const/16 p0, -0x28

    if-gt p1, p0, :cond_2

    :goto_0
    return p1

    :cond_2
    return v1
.end method

.method public static a(Lc/t/m/g/e7;)Lc/t/m/g/e7;
    .locals 3

    if-eqz p0, :cond_0

    .line 2
    new-instance v0, Lc/t/m/g/e7;

    invoke-direct {v0}, Lc/t/m/g/e7;-><init>()V

    .line 3
    iget-object v1, p0, Lc/t/m/g/e7;->a:Lc/t/m/g/e7$a;

    iput-object v1, v0, Lc/t/m/g/e7;->a:Lc/t/m/g/e7$a;

    .line 4
    iget v1, p0, Lc/t/m/g/e7;->b:I

    iput v1, v0, Lc/t/m/g/e7;->b:I

    .line 5
    iget v1, p0, Lc/t/m/g/e7;->c:I

    iput v1, v0, Lc/t/m/g/e7;->c:I

    .line 6
    iget v1, p0, Lc/t/m/g/e7;->d:I

    iput v1, v0, Lc/t/m/g/e7;->d:I

    .line 7
    iget-wide v1, p0, Lc/t/m/g/e7;->f:J

    iput-wide v1, v0, Lc/t/m/g/e7;->f:J

    .line 8
    iget v1, p0, Lc/t/m/g/e7;->e:I

    iput v1, v0, Lc/t/m/g/e7;->e:I

    .line 9
    iget v1, p0, Lc/t/m/g/e7;->l:I

    iput v1, v0, Lc/t/m/g/e7;->l:I

    .line 10
    iget v1, p0, Lc/t/m/g/e7;->m:I

    iput v1, v0, Lc/t/m/g/e7;->m:I

    .line 11
    iget v1, p0, Lc/t/m/g/e7;->n:I

    iput v1, v0, Lc/t/m/g/e7;->n:I

    .line 12
    iget-wide v1, p0, Lc/t/m/g/e7;->p:J

    iput-wide v1, v0, Lc/t/m/g/e7;->p:J

    .line 13
    iget-boolean v1, p0, Lc/t/m/g/e7;->r:Z

    iput-boolean v1, v0, Lc/t/m/g/e7;->r:Z

    .line 14
    iget v1, p0, Lc/t/m/g/e7;->i:I

    iput v1, v0, Lc/t/m/g/e7;->i:I

    .line 15
    iget v1, p0, Lc/t/m/g/e7;->h:I

    iput v1, v0, Lc/t/m/g/e7;->h:I

    .line 17
    iget v1, p0, Lc/t/m/g/e7;->j:I

    iput v1, v0, Lc/t/m/g/e7;->j:I

    .line 18
    iget v1, p0, Lc/t/m/g/e7;->g:I

    iput v1, v0, Lc/t/m/g/e7;->g:I

    .line 19
    iget v1, p0, Lc/t/m/g/e7;->k:I

    iput v1, v0, Lc/t/m/g/e7;->k:I

    .line 20
    iget-object v1, p0, Lc/t/m/g/e7;->s:Ljava/util/List;

    iput-object v1, v0, Lc/t/m/g/e7;->s:Ljava/util/List;

    .line 21
    iget-object v1, p0, Lc/t/m/g/e7;->t:Ljava/util/Set;

    iput-object v1, v0, Lc/t/m/g/e7;->t:Ljava/util/Set;

    .line 22
    iget-object v1, p0, Lc/t/m/g/e7;->u:Ljava/util/Set;

    iput-object v1, v0, Lc/t/m/g/e7;->u:Ljava/util/Set;

    .line 23
    iget-boolean p0, p0, Lc/t/m/g/e7;->o:Z

    iput-boolean p0, v0, Lc/t/m/g/e7;->o:Z

    return-object v0

    .line 24
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "cell info is null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static a(Lc/t/m/g/v5;Landroid/telephony/CellInfo;)Lc/t/m/g/e7;
    .locals 12

    const-string v0, "getcid, nr celltimestamp: "

    const-string v1, "getcid, lte celltimestamp: "

    const-string v2, "getcid, cdmaInfo celltimestamp: "

    const-string v3, "getcid, wcdma celltimestamp: "

    const-string v4, "getcid, gsmInfo celltimestamp: "

    .line 127
    sget-boolean v5, Lc/t/m/g/r6;->o:Z

    const-string v6, "TxCellInfo"

    if-eqz v5, :cond_0

    const-string v5, "newInstance, info: "

    invoke-static {v6, v5}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 v5, 0x2

    .line 129
    new-array v5, v5, [Ljava/lang/Object;

    const/4 v7, 0x0

    aput-object p1, v5, v7

    const/4 v8, 0x1

    aput-object p0, v5, v8

    invoke-static {v5}, Lc/t/m/g/b5;->a([Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 130
    sget-boolean p0, Lc/t/m/g/r6;->o:Z

    if-eqz p0, :cond_1

    const-string p0, "newInstance, info: hasNullObject"

    invoke-static {v6, p0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 132
    :cond_1
    new-instance p0, Lc/t/m/g/e7;

    invoke-direct {p0}, Lc/t/m/g/e7;-><init>()V

    return-object p0

    .line 134
    :cond_2
    invoke-virtual {p0}, Lc/t/m/g/v5;->h()Landroid/telephony/TelephonyManager;

    move-result-object v5

    .line 135
    new-instance v9, Lc/t/m/g/e7;

    invoke-direct {v9}, Lc/t/m/g/e7;-><init>()V

    .line 137
    :try_start_0
    instance-of v10, p1, Landroid/telephony/CellInfoCdma;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v11, "CellPrivcay"

    if-eqz v10, :cond_4

    .line 138
    :try_start_1
    check-cast p1, Landroid/telephony/CellInfoCdma;

    .line 139
    invoke-virtual {p1}, Landroid/telephony/CellInfoCdma;->getCellIdentity()Landroid/telephony/CellIdentityCdma;

    move-result-object v0

    .line 140
    sget-object v1, Lc/t/m/g/e7$a;->c:Lc/t/m/g/e7$a;

    iput-object v1, v9, Lc/t/m/g/e7;->a:Lc/t/m/g/e7$a;

    .line 141
    sget-object v1, Lc/t/m/g/e7$a;->c:Lc/t/m/g/e7$a;

    invoke-virtual {v9, v5, v1}, Lc/t/m/g/e7;->a(Landroid/telephony/TelephonyManager;Lc/t/m/g/e7$a;)V

    .line 142
    invoke-virtual {v0}, Landroid/telephony/CellIdentityCdma;->getSystemId()I

    move-result v1

    iput v1, v9, Lc/t/m/g/e7;->c:I

    .line 143
    invoke-virtual {v0}, Landroid/telephony/CellIdentityCdma;->getNetworkId()I

    move-result v1

    iput v1, v9, Lc/t/m/g/e7;->d:I

    .line 144
    invoke-virtual {v0}, Landroid/telephony/CellIdentityCdma;->getBasestationId()I

    move-result v1

    int-to-long v3, v1

    iput-wide v3, v9, Lc/t/m/g/e7;->f:J

    .line 145
    sget-boolean v1, Lc/t/m/g/r6;->o:Z

    if-eqz v1, :cond_3

    const-string v1, "getcid, cdma: "

    invoke-static {v11, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    :cond_3
    invoke-virtual {v0}, Landroid/telephony/CellIdentityCdma;->getLatitude()I

    move-result v1

    iput v1, v9, Lc/t/m/g/e7;->l:I

    .line 148
    invoke-virtual {v0}, Landroid/telephony/CellIdentityCdma;->getLongitude()I

    move-result v0

    iput v0, v9, Lc/t/m/g/e7;->m:I

    .line 149
    invoke-virtual {p1}, Landroid/telephony/CellInfoCdma;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthCdma;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/CellSignalStrengthCdma;->getDbm()I

    move-result v0

    .line 150
    sget-object v1, Lc/t/m/g/e7$a;->c:Lc/t/m/g/e7$a;

    invoke-static {v1, v0}, Lc/t/m/g/e7;->a(Lc/t/m/g/e7$a;I)I

    move-result v0

    iput v0, v9, Lc/t/m/g/e7;->e:I

    .line 151
    sget-boolean v0, Lc/t/m/g/r6;->o:Z

    if-eqz v0, :cond_e

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/telephony/CellInfoCdma;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v6, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 153
    :cond_4
    instance-of v2, p1, Landroid/telephony/CellInfoGsm;

    if-eqz v2, :cond_6

    .line 154
    check-cast p1, Landroid/telephony/CellInfoGsm;

    .line 155
    sget-object v0, Lc/t/m/g/e7$a;->b:Lc/t/m/g/e7$a;

    iput-object v0, v9, Lc/t/m/g/e7;->a:Lc/t/m/g/e7$a;

    .line 156
    invoke-virtual {p1}, Landroid/telephony/CellInfoGsm;->getCellIdentity()Landroid/telephony/CellIdentityGsm;

    move-result-object v0

    .line 157
    invoke-virtual {v0}, Landroid/telephony/CellIdentityGsm;->getLac()I

    move-result v1

    iput v1, v9, Lc/t/m/g/e7;->d:I

    .line 158
    invoke-virtual {v0}, Landroid/telephony/CellIdentityGsm;->getCid()I

    move-result v1

    int-to-long v1, v1

    iput-wide v1, v9, Lc/t/m/g/e7;->f:J

    .line 159
    sget-boolean v1, Lc/t/m/g/r6;->o:Z

    if-eqz v1, :cond_5

    const-string v1, "getcid, gsm: "

    invoke-static {v11, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    :cond_5
    invoke-virtual {v0}, Landroid/telephony/CellIdentityGsm;->getMcc()I

    move-result v1

    iput v1, v9, Lc/t/m/g/e7;->b:I

    .line 162
    invoke-virtual {v0}, Landroid/telephony/CellIdentityGsm;->getMnc()I

    move-result v0

    iput v0, v9, Lc/t/m/g/e7;->c:I

    .line 163
    invoke-virtual {p1}, Landroid/telephony/CellInfoGsm;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthGsm;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/CellSignalStrengthGsm;->getDbm()I

    move-result v0

    .line 164
    sget-object v1, Lc/t/m/g/e7$a;->b:Lc/t/m/g/e7$a;

    invoke-static {v1, v0}, Lc/t/m/g/e7;->a(Lc/t/m/g/e7$a;I)I

    move-result v0

    iput v0, v9, Lc/t/m/g/e7;->e:I

    .line 165
    sget-boolean v0, Lc/t/m/g/r6;->o:Z

    if-eqz v0, :cond_e

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/telephony/CellInfoGsm;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v6, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 167
    :cond_6
    instance-of v2, p1, Landroid/telephony/CellInfoWcdma;

    if-eqz v2, :cond_8

    .line 168
    check-cast p1, Landroid/telephony/CellInfoWcdma;

    .line 169
    sget-object v0, Lc/t/m/g/e7$a;->d:Lc/t/m/g/e7$a;

    iput-object v0, v9, Lc/t/m/g/e7;->a:Lc/t/m/g/e7$a;

    .line 170
    invoke-virtual {p1}, Landroid/telephony/CellInfoWcdma;->getCellIdentity()Landroid/telephony/CellIdentityWcdma;

    move-result-object v0

    .line 171
    invoke-virtual {v0}, Landroid/telephony/CellIdentityWcdma;->getLac()I

    move-result v1

    iput v1, v9, Lc/t/m/g/e7;->d:I

    .line 172
    invoke-virtual {v0}, Landroid/telephony/CellIdentityWcdma;->getCid()I

    move-result v1

    int-to-long v1, v1

    iput-wide v1, v9, Lc/t/m/g/e7;->f:J

    .line 173
    sget-boolean v1, Lc/t/m/g/r6;->o:Z

    if-eqz v1, :cond_7

    const-string v1, "getcid, wcdma: "

    invoke-static {v11, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 175
    :cond_7
    invoke-virtual {v0}, Landroid/telephony/CellIdentityWcdma;->getMcc()I

    move-result v1

    iput v1, v9, Lc/t/m/g/e7;->b:I

    .line 176
    invoke-virtual {v0}, Landroid/telephony/CellIdentityWcdma;->getMnc()I

    move-result v0

    iput v0, v9, Lc/t/m/g/e7;->c:I

    .line 177
    invoke-virtual {p1}, Landroid/telephony/CellInfoWcdma;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthWcdma;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/CellSignalStrengthWcdma;->getDbm()I

    move-result v0

    .line 178
    sget-object v1, Lc/t/m/g/e7$a;->d:Lc/t/m/g/e7$a;

    invoke-static {v1, v0}, Lc/t/m/g/e7;->a(Lc/t/m/g/e7$a;I)I

    move-result v0

    iput v0, v9, Lc/t/m/g/e7;->e:I

    .line 180
    sget-boolean v0, Lc/t/m/g/r6;->o:Z

    if-eqz v0, :cond_e

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/telephony/CellInfoWcdma;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v6, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 182
    :cond_8
    instance-of v2, p1, Landroid/telephony/CellInfoLte;

    if-eqz v2, :cond_c

    .line 183
    check-cast p1, Landroid/telephony/CellInfoLte;

    .line 184
    sget-object v0, Lc/t/m/g/e7$a;->e:Lc/t/m/g/e7$a;

    iput-object v0, v9, Lc/t/m/g/e7;->a:Lc/t/m/g/e7$a;

    .line 185
    invoke-virtual {p1}, Landroid/telephony/CellInfoLte;->getCellIdentity()Landroid/telephony/CellIdentityLte;

    move-result-object v0

    .line 186
    invoke-virtual {v0}, Landroid/telephony/CellIdentityLte;->getPci()I

    move-result v2

    iput v2, v9, Lc/t/m/g/e7;->i:I

    .line 187
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x18

    if-lt v2, v3, :cond_9

    .line 188
    invoke-static {v0}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/telephony/CellIdentityLte;)I

    move-result v2

    iput v2, v9, Lc/t/m/g/e7;->j:I

    .line 190
    :cond_9
    invoke-virtual {v0}, Landroid/telephony/CellIdentityLte;->getTac()I

    move-result v2

    iput v2, v9, Lc/t/m/g/e7;->d:I

    .line 191
    invoke-virtual {v0}, Landroid/telephony/CellIdentityLte;->getCi()I

    move-result v2

    int-to-long v2, v2

    iput-wide v2, v9, Lc/t/m/g/e7;->f:J

    .line 192
    sget-boolean v2, Lc/t/m/g/r6;->o:Z

    if-eqz v2, :cond_a

    const-string v2, "getcid, lte: "

    invoke-static {v11, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 194
    :cond_a
    invoke-virtual {v0}, Landroid/telephony/CellIdentityLte;->getMcc()I

    move-result v2

    iput v2, v9, Lc/t/m/g/e7;->b:I

    .line 195
    invoke-virtual {v0}, Landroid/telephony/CellIdentityLte;->getMnc()I

    move-result v0

    iput v0, v9, Lc/t/m/g/e7;->c:I

    .line 196
    invoke-virtual {p1}, Landroid/telephony/CellInfoLte;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthLte;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/CellSignalStrengthLte;->getDbm()I

    move-result v0

    .line 197
    sget-object v2, Lc/t/m/g/e7$a;->e:Lc/t/m/g/e7$a;

    invoke-static {v2, v0}, Lc/t/m/g/e7;->a(Lc/t/m/g/e7$a;I)I

    move-result v0

    iput v0, v9, Lc/t/m/g/e7;->e:I

    .line 198
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v0, v2, :cond_b

    .line 199
    invoke-virtual {p1}, Landroid/telephony/CellInfoLte;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthLte;

    move-result-object v0

    invoke-static {v0}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/telephony/CellSignalStrengthLte;)I

    move-result v0

    .line 200
    sget-object v2, Lc/t/m/g/e7$a;->e:Lc/t/m/g/e7$a;

    invoke-static {v2, v0}, Lc/t/m/g/e7;->a(Lc/t/m/g/e7$a;I)I

    move-result v0

    iput v0, v9, Lc/t/m/g/e7;->h:I

    .line 201
    invoke-virtual {p1}, Landroid/telephony/CellInfoLte;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthLte;

    move-result-object v0

    invoke-static {v0}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/telephony/CellSignalStrengthLte;)I

    move-result v0

    invoke-static {v0}, Lc/t/m/g/e7;->a(I)I

    move-result v0

    iput v0, v9, Lc/t/m/g/e7;->g:I

    .line 202
    invoke-virtual {p1}, Landroid/telephony/CellInfoLte;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthLte;

    move-result-object v0

    invoke-static {v0}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m$2(Landroid/telephony/CellSignalStrengthLte;)I

    move-result v0

    iput v0, v9, Lc/t/m/g/e7;->k:I

    .line 204
    :cond_b
    sget-boolean v0, Lc/t/m/g/r6;->o:Z

    if-eqz v0, :cond_e

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/telephony/CellInfoLte;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v6, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 206
    :cond_c
    invoke-static {p1}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    .line 207
    invoke-static {p1}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/Object;)Landroid/telephony/CellInfoNr;

    move-result-object p1

    .line 208
    sget-object v1, Lc/t/m/g/e7$a;->f:Lc/t/m/g/e7$a;

    iput-object v1, v9, Lc/t/m/g/e7;->a:Lc/t/m/g/e7$a;

    .line 209
    invoke-static {p1}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/telephony/CellInfoNr;)Landroid/telephony/CellIdentity;

    move-result-object v1

    invoke-static {v1}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/Object;)Landroid/telephony/CellIdentityNr;

    move-result-object v1

    .line 210
    invoke-static {v1}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/telephony/CellIdentityNr;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iput v2, v9, Lc/t/m/g/e7;->c:I

    .line 211
    invoke-static {v1}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/telephony/CellIdentityNr;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iput v2, v9, Lc/t/m/g/e7;->b:I

    .line 212
    invoke-static {v1}, Lc/t/m/g/e7;->a(Landroid/telephony/CellIdentityNr;)I

    move-result v2

    iput v2, v9, Lc/t/m/g/e7;->d:I

    .line 213
    invoke-static {v1}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/telephony/CellIdentityNr;)J

    move-result-wide v2

    iput-wide v2, v9, Lc/t/m/g/e7;->f:J

    .line 214
    sget-boolean v2, Lc/t/m/g/r6;->o:Z

    if-eqz v2, :cond_d

    const-string v2, "getcid, nr: "

    invoke-static {v11, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 216
    :cond_d
    invoke-static {v1}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/telephony/CellIdentityNr;)I

    move-result v2

    iput v2, v9, Lc/t/m/g/e7;->i:I

    .line 217
    invoke-static {v1}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m$2(Landroid/telephony/CellIdentityNr;)I

    move-result v1

    iput v1, v9, Lc/t/m/g/e7;->j:I

    .line 218
    invoke-static {p1}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/telephony/CellInfoNr;)Landroid/telephony/CellSignalStrength;

    move-result-object v1

    invoke-static {v1}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/Object;)Landroid/telephony/CellSignalStrengthNr;

    move-result-object v1

    .line 219
    invoke-static {v1}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/telephony/CellSignalStrengthNr;)I

    move-result v2

    .line 220
    sget-object v3, Lc/t/m/g/e7$a;->f:Lc/t/m/g/e7$a;

    invoke-static {v3, v2}, Lc/t/m/g/e7;->a(Lc/t/m/g/e7$a;I)I

    move-result v2

    iput v2, v9, Lc/t/m/g/e7;->e:I

    .line 221
    sget-object v2, Lc/t/m/g/e7$a;->f:Lc/t/m/g/e7$a;

    invoke-static {v1}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/telephony/CellSignalStrengthNr;)I

    move-result v3

    invoke-static {v2, v3}, Lc/t/m/g/e7;->a(Lc/t/m/g/e7$a;I)I

    move-result v2

    iput v2, v9, Lc/t/m/g/e7;->h:I

    .line 222
    invoke-static {v1}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m$2(Landroid/telephony/CellSignalStrengthNr;)I

    move-result v2

    invoke-static {v2}, Lc/t/m/g/e7;->a(I)I

    move-result v2

    iput v2, v9, Lc/t/m/g/e7;->g:I

    .line 224
    invoke-static {v1}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m$3(Landroid/telephony/CellSignalStrengthNr;)I

    move-result v1

    iput v1, v9, Lc/t/m/g/e7;->k:I

    .line 225
    sget-boolean v1, Lc/t/m/g/r6;->o:Z

    if-eqz v1, :cond_e

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/telephony/CellInfoNr;)J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ",sysTicktime = "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ",interval:"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-static {p1}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/telephony/CellInfoNr;)J

    move-result-wide v4

    sub-long/2addr v2, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v6, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    const-string v0, ""

    .line 228
    invoke-static {v6, v0, p1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 230
    :cond_e
    :goto_0
    invoke-static {}, Lc/t/m/g/s4;->a()Lc/t/m/g/s4;

    move-result-object p1

    iget-object p0, p0, Lc/t/m/g/v5;->a:Landroid/content/Context;

    invoke-virtual {p1, p0}, Lc/t/m/g/s4;->d(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_f

    .line 231
    sget-object p0, Lc/t/m/g/e7$a;->i:Lc/t/m/g/e7$a;

    iput-object p0, v9, Lc/t/m/g/e7;->a:Lc/t/m/g/e7$a;

    .line 233
    :cond_f
    invoke-virtual {v9}, Lc/t/m/g/e7;->i()Z

    move-result p0

    if-eqz p0, :cond_10

    .line 234
    iput-boolean v8, v9, Lc/t/m/g/e7;->r:Z

    .line 236
    :cond_10
    iget-object p0, v9, Lc/t/m/g/e7;->t:Ljava/util/Set;

    invoke-virtual {v9}, Lc/t/m/g/e7;->b()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 237
    iget-object p0, v9, Lc/t/m/g/e7;->u:Ljava/util/Set;

    invoke-virtual {v9}, Lc/t/m/g/e7;->c()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 238
    iput v7, v9, Lc/t/m/g/e7;->n:I

    return-object v9
.end method

.method public static a(Lc/t/m/g/v5;Lc/t/m/g/h7;)Lc/t/m/g/e7;
    .locals 9

    .line 253
    sget-boolean v0, Lc/t/m/g/r6;->o:Z

    const-string v1, "TxCellInfo"

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "newInstanceFromCellInfos, infos: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 254
    :cond_0
    sget-boolean v0, Lc/t/m/g/r6;->o:Z

    const-string v2, "CellPrivcay"

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "newInstanceFromCellInfos\uff1a systemCell.isFromListenChanged: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v3, p1, Lc/t/m/g/h7;->c:Z

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    if-eqz p0, :cond_14

    if-nez p1, :cond_2

    goto/16 :goto_3

    .line 259
    :cond_2
    check-cast p1, Lc/t/m/g/i7;

    .line 260
    sget-boolean v0, Lc/t/m/g/r6;->o:Z

    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "systemCellInfo,"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 261
    :cond_3
    iget-boolean v0, p1, Lc/t/m/g/h7;->c:Z

    if-nez v0, :cond_6

    .line 262
    invoke-virtual {p1}, Lc/t/m/g/h7;->a()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 263
    invoke-static {p0}, Lc/t/m/g/a8;->a(Lc/t/m/g/v5;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p1, Lc/t/m/g/i7;->f:Ljava/util/List;

    .line 264
    sget-boolean v0, Lc/t/m/g/r6;->o:Z

    if-eqz v0, :cond_4

    const-string v0, "newInstanceFromCellInfo from systems getCellInfosQuietly"

    invoke-static {v2, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 265
    :cond_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, p1, Lc/t/m/g/h7;->b:J

    goto :goto_0

    .line 267
    :cond_5
    sget-boolean v0, Lc/t/m/g/r6;->o:Z

    if-eqz v0, :cond_7

    const-string v0, "newInstanceFromCellInfos, cellinfo has not expired, not need get from system"

    invoke-static {v2, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 271
    :cond_6
    sget-boolean v0, Lc/t/m/g/r6;->o:Z

    if-eqz v0, :cond_7

    const-string v0, "newInstanceFromCellInfos, cell is already update, not need get from system"

    invoke-static {v2, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 274
    :cond_7
    :goto_0
    invoke-virtual {p1}, Lc/t/m/g/h7;->b()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 275
    sget-boolean p0, Lc/t/m/g/r6;->o:Z

    if-eqz p0, :cond_8

    const-string p0, "newInstanceFromCellInfos, use cach cellinfo"

    invoke-static {v2, p0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 276
    :cond_8
    iget-object p0, p1, Lc/t/m/g/h7;->d:Lc/t/m/g/e7;

    return-object p0

    .line 279
    :cond_9
    iget-object v0, p1, Lc/t/m/g/i7;->f:Ljava/util/List;

    if-eqz v0, :cond_12

    .line 280
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-nez v3, :cond_a

    goto/16 :goto_2

    .line 286
    :cond_a
    sget-boolean v3, Lc/t/m/g/r6;->o:Z

    if-eqz v3, :cond_b

    const-string v3, "newInstanceFromCellInfos,start to update cid"

    invoke-static {v1, v3}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 287
    :cond_b
    sget-boolean v1, Lc/t/m/g/r6;->o:Z

    if-eqz v1, :cond_c

    const-string v1, "newInstanceFromCellInfos, force build txcellinfo"

    invoke-static {v2, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 288
    :cond_c
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 289
    new-instance v3, Lc/t/m/g/e7;

    invoke-direct {v3}, Lc/t/m/g/e7;-><init>()V

    .line 291
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v4, 0x1

    const/4 v5, 0x1

    :cond_d
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_10

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/telephony/CellInfo;

    if-eqz v6, :cond_d

    .line 292
    invoke-virtual {v6}, Landroid/telephony/CellInfo;->isRegistered()Z

    move-result v8

    if-eqz v8, :cond_d

    .line 293
    invoke-static {p0, v6}, Lc/t/m/g/e7;->a(Lc/t/m/g/v5;Landroid/telephony/CellInfo;)Lc/t/m/g/e7;

    move-result-object v6

    const-string v8, "pref_cell_info_new"

    .line 294
    invoke-static {v8, v6}, Lc/t/m/g/a8;->a(Ljava/lang/String;Lc/t/m/g/e7;)Z

    .line 295
    invoke-virtual {v6}, Lc/t/m/g/e7;->i()Z

    move-result v8

    if-eqz v8, :cond_f

    .line 296
    iput-boolean v4, v3, Lc/t/m/g/e7;->r:Z

    if-eqz v5, :cond_e

    move-object v3, v6

    const/4 v5, 0x0

    goto :goto_1

    .line 300
    :cond_e
    iget-object v7, v3, Lc/t/m/g/e7;->u:Ljava/util/Set;

    invoke-virtual {v6}, Lc/t/m/g/e7;->c()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_d

    .line 301
    iget-object v7, v3, Lc/t/m/g/e7;->t:Ljava/util/Set;

    invoke-virtual {v6}, Lc/t/m/g/e7;->b()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 302
    iget-object v7, v3, Lc/t/m/g/e7;->u:Ljava/util/Set;

    invoke-virtual {v6}, Lc/t/m/g/e7;->c()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 303
    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 306
    :cond_f
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "invalid!"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Lc/t/m/g/e7;->k()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "Cells"

    invoke-static {v7, v6}, Lc/t/m/g/u4;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 310
    :cond_10
    iput-object v1, v3, Lc/t/m/g/e7;->s:Ljava/util/List;

    .line 311
    iput v7, v3, Lc/t/m/g/e7;->n:I

    .line 312
    iput-object v3, p1, Lc/t/m/g/h7;->d:Lc/t/m/g/e7;

    .line 313
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p1, Lc/t/m/g/h7;->e:J

    .line 314
    sget-boolean p0, Lc/t/m/g/r6;->o:Z

    if-eqz p0, :cond_11

    const-string p0, "newInstanceFromCellInfos, build a new txcellinfo"

    invoke-static {v2, p0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_11
    return-object v3

    .line 315
    :cond_12
    :goto_2
    sget-boolean p0, Lc/t/m/g/r6;->o:Z

    if-eqz p0, :cond_13

    const-string p0, "newInstanceFromCellInfos, system cellinfo size 0"

    invoke-static {v2, p0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 316
    :cond_13
    new-instance p0, Lc/t/m/g/e7;

    invoke-direct {p0}, Lc/t/m/g/e7;-><init>()V

    return-object p0

    .line 317
    :cond_14
    :goto_3
    sget-boolean p0, Lc/t/m/g/r6;->o:Z

    if-eqz p0, :cond_15

    const-string p0, "newInstanceFromCellInfos return empty cell"

    invoke-static {v2, p0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 318
    :cond_15
    new-instance p0, Lc/t/m/g/e7;

    invoke-direct {p0}, Lc/t/m/g/e7;-><init>()V

    return-object p0
.end method

.method public static a(Lc/t/m/g/v5;Lc/t/m/g/h7;Z)Lc/t/m/g/e7;
    .locals 9

    .line 25
    invoke-virtual {p0}, Lc/t/m/g/v5;->m()Z

    move-result v0

    if-eqz v0, :cond_13

    if-nez p1, :cond_0

    goto/16 :goto_3

    .line 28
    :cond_0
    check-cast p1, Lc/t/m/g/j7;

    .line 29
    sget-boolean v0, Lc/t/m/g/r6;->o:Z

    const-string v1, "TxCellInfo"

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "newInstanceFromCellLocation,"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const-string v0, "CellPrivcay"

    if-nez p2, :cond_4

    .line 30
    iget-boolean p2, p1, Lc/t/m/g/h7;->c:Z

    if-nez p2, :cond_2

    goto :goto_0

    .line 37
    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p1, Lc/t/m/g/h7;->b:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0xbb8

    cmp-long p2, v2, v4

    if-ltz p2, :cond_6

    .line 39
    invoke-static {p0}, Lc/t/m/g/a8;->b(Lc/t/m/g/v5;)Landroid/telephony/CellLocation;

    move-result-object p2

    iput-object p2, p1, Lc/t/m/g/j7;->f:Landroid/telephony/CellLocation;

    .line 40
    sget-boolean p2, Lc/t/m/g/r6;->o:Z

    if-eqz p2, :cond_3

    const-string p2, "getCellLocationQuietly from system\uff0c due to changed"

    invoke-static {v0, p2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 41
    :cond_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p1, Lc/t/m/g/h7;->b:J

    goto :goto_1

    .line 42
    :cond_4
    :goto_0
    invoke-virtual {p1}, Lc/t/m/g/h7;->a()Z

    move-result p2

    if-eqz p2, :cond_6

    .line 43
    invoke-static {p0}, Lc/t/m/g/a8;->b(Lc/t/m/g/v5;)Landroid/telephony/CellLocation;

    move-result-object p2

    iput-object p2, p1, Lc/t/m/g/j7;->f:Landroid/telephony/CellLocation;

    .line 44
    sget-boolean p2, Lc/t/m/g/r6;->o:Z

    if-eqz p2, :cond_5

    const-string p2, "getCellLocationQuietly from system"

    invoke-static {v0, p2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    :cond_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p1, Lc/t/m/g/h7;->b:J

    .line 56
    :cond_6
    :goto_1
    invoke-virtual {p1}, Lc/t/m/g/h7;->b()Z

    move-result p2

    if-eqz p2, :cond_8

    .line 57
    sget-boolean p0, Lc/t/m/g/r6;->o:Z

    if-eqz p0, :cond_7

    const-string p0, "newInstanceFromCellLocation,use cach"

    invoke-static {v1, p0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    :cond_7
    iget-object p0, p1, Lc/t/m/g/h7;->d:Lc/t/m/g/e7;

    return-object p0

    .line 61
    :cond_8
    iget-object p2, p1, Lc/t/m/g/j7;->f:Landroid/telephony/CellLocation;

    .line 62
    iget-object v2, p1, Lc/t/m/g/j7;->g:Landroid/telephony/SignalStrength;

    if-nez p2, :cond_a

    .line 65
    sget-boolean p0, Lc/t/m/g/r6;->o:Z

    if-eqz p0, :cond_9

    const-string p0, "newInstanceFromCellLocation,cellLocation is null"

    invoke-static {v1, p0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 66
    :cond_9
    new-instance p0, Lc/t/m/g/e7;

    invoke-direct {p0}, Lc/t/m/g/e7;-><init>()V

    return-object p0

    .line 69
    :cond_a
    sget-boolean v3, Lc/t/m/g/r6;->o:Z

    if-eqz v3, :cond_b

    const-string v3, "newInstanceFromCellLocation,start to update cid"

    invoke-static {v1, v3}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    :cond_b
    invoke-virtual {p0}, Lc/t/m/g/v5;->h()Landroid/telephony/TelephonyManager;

    move-result-object v3

    .line 71
    new-instance v4, Lc/t/m/g/e7;

    invoke-direct {v4}, Lc/t/m/g/e7;-><init>()V

    .line 73
    :try_start_0
    instance-of v5, p2, Landroid/telephony/cdma/CdmaCellLocation;

    const/4 v6, -0x1

    if-eqz v5, :cond_e

    .line 74
    check-cast p2, Landroid/telephony/cdma/CdmaCellLocation;

    .line 75
    sget-object v5, Lc/t/m/g/e7$a;->c:Lc/t/m/g/e7$a;

    iput-object v5, v4, Lc/t/m/g/e7;->a:Lc/t/m/g/e7$a;

    .line 76
    sget-object v5, Lc/t/m/g/e7$a;->c:Lc/t/m/g/e7$a;

    invoke-virtual {v4, v3, v5}, Lc/t/m/g/e7;->a(Landroid/telephony/TelephonyManager;Lc/t/m/g/e7$a;)V

    .line 77
    invoke-virtual {p2}, Landroid/telephony/cdma/CdmaCellLocation;->getSystemId()I

    move-result v3

    iput v3, v4, Lc/t/m/g/e7;->c:I

    .line 78
    invoke-virtual {p2}, Landroid/telephony/cdma/CdmaCellLocation;->getNetworkId()I

    move-result v3

    iput v3, v4, Lc/t/m/g/e7;->d:I

    .line 79
    invoke-virtual {p2}, Landroid/telephony/cdma/CdmaCellLocation;->getBaseStationId()I

    move-result v3

    int-to-long v7, v3

    iput-wide v7, v4, Lc/t/m/g/e7;->f:J

    .line 80
    sget-boolean v3, Lc/t/m/g/r6;->o:Z

    if-eqz v3, :cond_c

    const-string v3, "cellLocation getCid cdma"

    invoke-static {v0, v3}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    :cond_c
    invoke-virtual {p2}, Landroid/telephony/cdma/CdmaCellLocation;->getBaseStationLatitude()I

    move-result v0

    iput v0, v4, Lc/t/m/g/e7;->l:I

    .line 82
    invoke-virtual {p2}, Landroid/telephony/cdma/CdmaCellLocation;->getBaseStationLongitude()I

    move-result p2

    iput p2, v4, Lc/t/m/g/e7;->m:I

    if-nez v2, :cond_d

    .line 84
    iput v6, v4, Lc/t/m/g/e7;->e:I

    goto :goto_2

    .line 86
    :cond_d
    invoke-virtual {v2}, Landroid/telephony/SignalStrength;->getCdmaDbm()I

    move-result p2

    .line 87
    iput p2, v4, Lc/t/m/g/e7;->e:I

    goto :goto_2

    .line 90
    :cond_e
    check-cast p2, Landroid/telephony/gsm/GsmCellLocation;

    .line 91
    sget-object v5, Lc/t/m/g/e7$a;->b:Lc/t/m/g/e7$a;

    iput-object v5, v4, Lc/t/m/g/e7;->a:Lc/t/m/g/e7$a;

    .line 92
    sget-object v5, Lc/t/m/g/e7$a;->b:Lc/t/m/g/e7$a;

    invoke-virtual {v4, v3, v5}, Lc/t/m/g/e7;->a(Landroid/telephony/TelephonyManager;Lc/t/m/g/e7$a;)V

    .line 93
    invoke-virtual {p2}, Landroid/telephony/gsm/GsmCellLocation;->getLac()I

    move-result v3

    iput v3, v4, Lc/t/m/g/e7;->d:I

    .line 94
    invoke-virtual {p2}, Landroid/telephony/gsm/GsmCellLocation;->getCid()I

    move-result p2

    int-to-long v7, p2

    iput-wide v7, v4, Lc/t/m/g/e7;->f:J

    .line 95
    sget-boolean p2, Lc/t/m/g/r6;->o:Z

    if-eqz p2, :cond_f

    const-string p2, "cellLocation getCid gsm"

    invoke-static {v0, p2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_f
    if-nez v2, :cond_10

    .line 103
    iput v6, v4, Lc/t/m/g/e7;->e:I

    goto :goto_2

    .line 105
    :cond_10
    invoke-virtual {v2}, Landroid/telephony/SignalStrength;->getGsmSignalStrength()I

    move-result p2

    mul-int/lit8 p2, p2, 0x2

    add-int/lit8 p2, p2, -0x71

    .line 106
    iput p2, v4, Lc/t/m/g/e7;->e:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p2

    const-string v0, ""

    .line 110
    invoke-static {v1, v0, p2}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 112
    :goto_2
    invoke-virtual {v4}, Lc/t/m/g/e7;->i()Z

    move-result p2

    const/4 v0, 0x1

    if-eqz p2, :cond_11

    .line 113
    iput-boolean v0, v4, Lc/t/m/g/e7;->r:Z

    .line 115
    :cond_11
    invoke-static {}, Lc/t/m/g/s4;->a()Lc/t/m/g/s4;

    move-result-object p2

    iget-object p0, p0, Lc/t/m/g/v5;->a:Landroid/content/Context;

    invoke-virtual {p2, p0}, Lc/t/m/g/s4;->d(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_12

    .line 116
    sget-object p0, Lc/t/m/g/e7$a;->i:Lc/t/m/g/e7$a;

    iput-object p0, v4, Lc/t/m/g/e7;->a:Lc/t/m/g/e7$a;

    .line 118
    :cond_12
    iget-object p0, v4, Lc/t/m/g/e7;->t:Ljava/util/Set;

    invoke-virtual {v4}, Lc/t/m/g/e7;->b()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 119
    iget-object p0, v4, Lc/t/m/g/e7;->u:Ljava/util/Set;

    invoke-virtual {v4}, Lc/t/m/g/e7;->c()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 120
    iput v0, v4, Lc/t/m/g/e7;->n:I

    const-string p0, "pref_cell_loc_new"

    .line 122
    invoke-static {p0, v4}, Lc/t/m/g/a8;->a(Ljava/lang/String;Lc/t/m/g/e7;)Z

    .line 124
    iput-object v4, p1, Lc/t/m/g/h7;->d:Lc/t/m/g/e7;

    .line 125
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p1, Lc/t/m/g/h7;->e:J

    return-object v4

    .line 126
    :cond_13
    :goto_3
    new-instance p0, Lc/t/m/g/e7;

    invoke-direct {p0}, Lc/t/m/g/e7;-><init>()V

    return-object p0
.end method


# virtual methods
.method public a()I
    .locals 1

    const/16 v0, 0x2713

    return v0
.end method

.method public final a(Landroid/telephony/TelephonyManager;Lc/t/m/g/e7$a;)V
    .locals 6

    .line 319
    invoke-virtual {p1}, Landroid/telephony/TelephonyManager;->getNetworkOperator()Ljava/lang/String;

    move-result-object p1

    .line 320
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MCCMNC:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TxCellInfo"

    invoke-static {v1, v0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0x1cc

    const/4 v2, 0x0

    if-eqz p1, :cond_3

    .line 322
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x5

    if-lt v3, v4, :cond_3

    const/4 v3, 0x3

    .line 324
    :try_start_0
    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 325
    :try_start_1
    invoke-virtual {p1, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-ne v5, v0, :cond_0

    if-ne v4, v3, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    .line 327
    :try_start_2
    sget-object v3, Lc/t/m/g/e7$a;->c:Lc/t/m/g/e7$a;

    if-eq p2, v3, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    const/16 v3, 0xb

    if-ne p2, v3, :cond_1

    const/16 p2, 0x9

    .line 328
    invoke-virtual {p1, p2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p2

    move v2, v4

    goto :goto_3

    :cond_1
    :goto_1
    if-eqz v0, :cond_2

    goto :goto_2

    :cond_2
    move v2, v4

    :goto_2
    move v0, v5

    goto :goto_5

    :catchall_1
    move-exception p2

    :goto_3
    move v0, v5

    goto :goto_4

    :catchall_2
    move-exception p2

    .line 334
    :goto_4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_5
    if-lez v0, :cond_4

    if-ltz v2, :cond_4

    .line 338
    iput v0, p0, Lc/t/m/g/e7;->b:I

    .line 339
    iput v2, p0, Lc/t/m/g/e7;->c:I

    :cond_4
    return-void
.end method

.method public a(J)Z
    .locals 4

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lc/t/m/g/e7;->p:J

    sub-long/2addr v0, v2

    cmp-long v2, v0, p1

    if-gez v2, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public b()Ljava/lang/String;
    .locals 3

    .line 3
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lc/t/m/g/e7;->b:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget v1, p0, Lc/t/m/g/e7;->c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget v1, p0, Lc/t/m/g/e7;->d:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lc/t/m/g/e7;->f:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    iget v1, p0, Lc/t/m/g/e7;->e:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public b(J)V
    .locals 0

    .line 2
    iput-wide p1, p0, Lc/t/m/g/e7;->p:J

    return-void
.end method

.method public b(Lc/t/m/g/e7;)Z
    .locals 1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 1
    :cond_0
    invoke-virtual {p0}, Lc/t/m/g/e7;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lc/t/m/g/e7;->b()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public c()Ljava/lang/String;
    .locals 3

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lc/t/m/g/e7;->b:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget v1, p0, Lc/t/m/g/e7;->c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget v1, p0, Lc/t/m/g/e7;->d:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lc/t/m/g/e7;->f:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final c(Lc/t/m/g/e7;)Lorg/json/JSONObject;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 2
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 3
    iget v1, p1, Lc/t/m/g/e7;->b:I

    const-string v2, "mcc"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 4
    iget v1, p1, Lc/t/m/g/e7;->c:I

    const-string v2, "mnc"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 5
    iget v1, p1, Lc/t/m/g/e7;->d:I

    const-string v2, "lac"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 6
    iget-wide v1, p1, Lc/t/m/g/e7;->f:J

    const-string v3, "cellid"

    invoke-virtual {v0, v3, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 7
    iget v1, p1, Lc/t/m/g/e7;->e:I

    const-string v2, "rss"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 8
    iget v1, p1, Lc/t/m/g/e7;->i:I

    const-string v2, "pci"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 10
    iget v1, p1, Lc/t/m/g/e7;->h:I

    const-string v2, "ssrsrp"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 11
    iget v1, p1, Lc/t/m/g/e7;->g:I

    const-string v2, "csisinr"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 12
    iget v1, p1, Lc/t/m/g/e7;->j:I

    const-string v2, "earfcn"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 13
    iget v1, p1, Lc/t/m/g/e7;->k:I

    const-string v2, "rsrq"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 14
    iget-object v1, p1, Lc/t/m/g/e7;->a:Lc/t/m/g/e7$a;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const-string v2, "networktype"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 15
    iget v1, p1, Lc/t/m/g/e7;->n:I

    const-string v2, "src"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 16
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-wide v3, p1, Lc/t/m/g/e7;->p:J

    sub-long/2addr v1, v3

    long-to-int p1, v1

    div-int/lit16 p1, p1, 0x3e8

    const-string v1, "ts"

    .line 17
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    return-object v0
.end method

.method public d()J
    .locals 2

    .line 1
    iget-wide v0, p0, Lc/t/m/g/e7;->q:J

    return-wide v0
.end method

.method public e()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lc/t/m/g/e7;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lc/t/m/g/e7;->s:Ljava/util/List;

    if-nez v0, :cond_0

    .line 2
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lc/t/m/g/e7;->s:Ljava/util/List;

    .line 4
    :cond_0
    iget-object v0, p0, Lc/t/m/g/e7;->s:Ljava/util/List;

    return-object v0
.end method

.method public f()I
    .locals 1

    .line 1
    iget v0, p0, Lc/t/m/g/e7;->e:I

    return v0
.end method

.method public g()J
    .locals 2

    .line 1
    iget-wide v0, p0, Lc/t/m/g/e7;->p:J

    return-wide v0
.end method

.method public h()Z
    .locals 9

    .line 1
    iget-object v0, p0, Lc/t/m/g/e7;->v:[J

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget-wide v4, v0, v3

    .line 2
    iget-wide v6, p0, Lc/t/m/g/e7;->f:J

    cmp-long v8, v6, v4

    if-nez v8, :cond_0

    return v2

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 6
    :cond_1
    iget v0, p0, Lc/t/m/g/e7;->b:I

    if-ltz v0, :cond_2

    iget v1, p0, Lc/t/m/g/e7;->c:I

    if-ltz v1, :cond_2

    const/16 v3, 0x217

    if-eq v0, v3, :cond_2

    if-eq v1, v3, :cond_2

    iget v0, p0, Lc/t/m/g/e7;->d:I

    if-ltz v0, :cond_2

    const v1, 0x7fffffff

    if-eq v0, v1, :cond_2

    const/16 v1, 0x64f0

    if-eq v0, v1, :cond_2

    iget-wide v0, p0, Lc/t/m/g/e7;->f:J

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-lez v5, :cond_2

    const/4 v0, 0x1

    return v0

    :cond_2
    return v2
.end method

.method public i()Z
    .locals 5

    .line 1
    iget-object v0, p0, Lc/t/m/g/e7;->a:Lc/t/m/g/e7$a;

    sget-object v1, Lc/t/m/g/e7$a;->c:Lc/t/m/g/e7$a;

    if-eq v0, v1, :cond_0

    .line 2
    invoke-virtual {p0}, Lc/t/m/g/e7;->h()Z

    move-result v0

    return v0

    .line 4
    :cond_0
    iget v0, p0, Lc/t/m/g/e7;->b:I

    if-ltz v0, :cond_1

    iget v1, p0, Lc/t/m/g/e7;->c:I

    if-ltz v1, :cond_1

    const/16 v2, 0x217

    if-eq v0, v2, :cond_1

    if-eq v1, v2, :cond_1

    iget v0, p0, Lc/t/m/g/e7;->d:I

    if-ltz v0, :cond_1

    const v1, 0xffff

    if-eq v0, v1, :cond_1

    iget-wide v0, p0, Lc/t/m/g/e7;->f:J

    const-wide/32 v2, 0xffff

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public j()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lc/t/m/g/e7;->r:Z

    return v0
.end method

.method public k()Ljava/lang/String;
    .locals 4

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lc/t/m/g/e7;->b:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lc/t/m/g/e7;->c:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lc/t/m/g/e7;->d:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lc/t/m/g/e7;->f:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lc/t/m/g/e7;->e:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public l()Ljava/lang/String;
    .locals 3

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lc/t/m/g/e7;->b:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lc/t/m/g/e7;->c:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lc/t/m/g/e7;->d:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lc/t/m/g/e7;->f:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public m()Ljava/lang/String;
    .locals 6

    .line 1
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 2
    invoke-virtual {p0, p0}, Lc/t/m/g/e7;->c(Lc/t/m/g/e7;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 3
    invoke-virtual {p0}, Lc/t/m/g/e7;->e()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lc/t/m/g/e7;

    .line 4
    invoke-virtual {p0, v2}, Lc/t/m/g/e7;->c(Lc/t/m/g/e7;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    .line 6
    :cond_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 7
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lc/t/m/g/e7;->p:J

    sub-long/2addr v2, v4

    long-to-int v3, v2

    div-int/lit16 v3, v3, 0x3e8

    const-string v2, "tr"

    .line 8
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v2, "cells"

    .line 9
    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 10
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 12
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TxCellInfo"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const-string v0, ""

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TxCellInfo [PhoneType="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lc/t/m/g/e7;->a:Lc/t/m/g/e7$a;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", MCC="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lc/t/m/g/e7;->b:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", MNC="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lc/t/m/g/e7;->c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", LAC="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lc/t/m/g/e7;->d:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", CID="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lc/t/m/g/e7;->f:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", RSSI="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lc/t/m/g/e7;->e:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", LAT="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lc/t/m/g/e7;->l:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", LNG="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lc/t/m/g/e7;->m:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lc/t/m/g/e7;->p:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

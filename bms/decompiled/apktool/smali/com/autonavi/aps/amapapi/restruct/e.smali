.class public final Lcom/autonavi/aps/amapapi/restruct/e;
.super Ljava/lang/Object;
.source "CgiManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/autonavi/aps/amapapi/restruct/e$b;,
        Lcom/autonavi/aps/amapapi/restruct/e$a;
    }
.end annotation


# instance fields
.field a:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/autonavi/aps/amapapi/restruct/d;",
            ">;"
        }
    .end annotation
.end field

.field b:Landroid/telephony/TelephonyManager;

.field c:Landroid/telephony/PhoneStateListener;

.field d:Landroid/telephony/SignalStrength;

.field e:Z

.field f:Ljava/lang/StringBuilder;

.field g:Ljava/lang/String;

.field private h:Landroid/content/Context;

.field private i:Z

.field private j:Z

.field private k:Ljava/lang/String;

.field private l:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/autonavi/aps/amapapi/restruct/d;",
            ">;"
        }
    .end annotation
.end field

.field private m:Lcom/autonavi/aps/amapapi/restruct/c;

.field private n:J

.field private o:Z

.field private p:Ljava/lang/Object;

.field private q:Landroid/telephony/TelephonyManager$CellInfoCallback;

.field private r:Z

.field private s:Ljava/lang/String;

.field private t:Ljava/lang/String;

.field private volatile u:Z

.field private volatile v:Z

.field private volatile w:Z

.field private x:Lcom/autonavi/aps/amapapi/c;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;)V
    .locals 4

    .line 134
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->i:Z

    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->j:Z

    .line 78
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->a:Ljava/util/ArrayList;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->k:Ljava/lang/String;

    .line 83
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/autonavi/aps/amapapi/restruct/e;->l:Ljava/util/ArrayList;

    iput-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    iput-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->m:Lcom/autonavi/aps/amapapi/restruct/c;

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/autonavi/aps/amapapi/restruct/e;->n:J

    iput-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->c:Landroid/telephony/PhoneStateListener;

    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->o:Z

    .line 99
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Lcom/autonavi/aps/amapapi/restruct/e;->p:Ljava/lang/Object;

    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->r:Z

    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->e:Z

    iput-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    iput-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->s:Ljava/lang/String;

    iput-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->t:Ljava/lang/String;

    iput-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->g:Ljava/lang/String;

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->u:Z

    iput-boolean v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->v:Z

    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->w:Z

    .line 135
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->h:Landroid/content/Context;

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    if-nez v0, :cond_0

    const-string v0, "phone"

    .line 144
    invoke-static {p1, v0}, Lcom/autonavi/aps/amapapi/utils/j;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    .line 147
    :cond_0
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/e;->o()V

    .line 148
    new-instance v0, Lcom/autonavi/aps/amapapi/restruct/c;

    const-string v1, "cellAge"

    invoke-direct {v0, p1, v1, p2}, Lcom/autonavi/aps/amapapi/restruct/c;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->m:Lcom/autonavi/aps/amapapi/restruct/c;

    .line 149
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/c;->a()V

    return-void
.end method

.method static synthetic a(Lcom/autonavi/aps/amapapi/restruct/e;J)J
    .locals 0

    .line 55
    iput-wide p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->n:J

    return-wide p1
.end method

.method private static a(IZIIIII)Lcom/autonavi/aps/amapapi/restruct/d;
    .locals 1

    .line 1035
    new-instance v0, Lcom/autonavi/aps/amapapi/restruct/d;

    invoke-direct {v0, p0, p1}, Lcom/autonavi/aps/amapapi/restruct/d;-><init>(IZ)V

    .line 1036
    iput p2, v0, Lcom/autonavi/aps/amapapi/restruct/d;->a:I

    .line 1037
    iput p3, v0, Lcom/autonavi/aps/amapapi/restruct/d;->b:I

    .line 1038
    iput p4, v0, Lcom/autonavi/aps/amapapi/restruct/d;->c:I

    .line 1039
    iput p5, v0, Lcom/autonavi/aps/amapapi/restruct/d;->d:I

    .line 1040
    iput p6, v0, Lcom/autonavi/aps/amapapi/restruct/d;->k:I

    return-object v0
.end method

.method private a(Landroid/telephony/CellInfoCdma;Z)Lcom/autonavi/aps/amapapi/restruct/d;
    .locals 11

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 996
    invoke-virtual {p1}, Landroid/telephony/CellInfoCdma;->getCellIdentity()Landroid/telephony/CellIdentityCdma;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 999
    :cond_0
    invoke-virtual {p1}, Landroid/telephony/CellInfoCdma;->getCellIdentity()Landroid/telephony/CellIdentityCdma;

    move-result-object v1

    .line 1000
    invoke-virtual {v1}, Landroid/telephony/CellIdentityCdma;->getSystemId()I

    move-result v2

    if-lez v2, :cond_1

    invoke-virtual {v1}, Landroid/telephony/CellIdentityCdma;->getNetworkId()I

    move-result v2

    if-ltz v2, :cond_1

    invoke-virtual {v1}, Landroid/telephony/CellIdentityCdma;->getBasestationId()I

    move-result v1

    if-ltz v1, :cond_1

    .line 1001
    invoke-virtual {p1}, Landroid/telephony/CellInfoCdma;->getCellIdentity()Landroid/telephony/CellIdentityCdma;

    move-result-object v0

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    .line 1002
    invoke-static {v1}, Lcom/autonavi/aps/amapapi/utils/j;->a(Landroid/telephony/TelephonyManager;)[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    .line 1006
    :try_start_0
    aget-object v3, v1, v2

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v4, 0x1

    .line 1007
    :try_start_1
    aget-object v1, v1, v4

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move v7, v2

    move v6, v3

    goto :goto_0

    :catchall_0
    const/4 v3, 0x0

    :catchall_1
    move v6, v3

    const/4 v7, 0x0

    :goto_0
    const/4 v4, 0x2

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 1010
    invoke-virtual {p1}, Landroid/telephony/CellInfoCdma;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthCdma;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/CellSignalStrengthCdma;->getCdmaDbm()I

    move-result v10

    move v5, p2

    .line 1009
    invoke-static/range {v4 .. v10}, Lcom/autonavi/aps/amapapi/restruct/e;->a(IZIIIII)Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object p2

    .line 1011
    invoke-virtual {v0}, Landroid/telephony/CellIdentityCdma;->getSystemId()I

    move-result v1

    iput v1, p2, Lcom/autonavi/aps/amapapi/restruct/d;->h:I

    .line 1012
    invoke-virtual {v0}, Landroid/telephony/CellIdentityCdma;->getNetworkId()I

    move-result v1

    iput v1, p2, Lcom/autonavi/aps/amapapi/restruct/d;->i:I

    .line 1013
    invoke-virtual {v0}, Landroid/telephony/CellIdentityCdma;->getBasestationId()I

    move-result v1

    iput v1, p2, Lcom/autonavi/aps/amapapi/restruct/d;->j:I

    .line 1014
    invoke-virtual {v0}, Landroid/telephony/CellIdentityCdma;->getLatitude()I

    move-result v1

    iput v1, p2, Lcom/autonavi/aps/amapapi/restruct/d;->f:I

    .line 1015
    invoke-virtual {v0}, Landroid/telephony/CellIdentityCdma;->getLongitude()I

    move-result v0

    iput v0, p2, Lcom/autonavi/aps/amapapi/restruct/d;->g:I

    .line 1016
    invoke-virtual {p1}, Landroid/telephony/CellInfoCdma;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthCdma;

    move-result-object p1

    invoke-virtual {p1}, Landroid/telephony/CellSignalStrengthCdma;->getCdmaDbm()I

    move-result p1

    iput p1, p2, Lcom/autonavi/aps/amapapi/restruct/d;->s:I

    return-object p2

    :cond_1
    :goto_1
    return-object v0
.end method

.method private static a(Landroid/telephony/CellInfoGsm;Z)Lcom/autonavi/aps/amapapi/restruct/d;
    .locals 8

    if-eqz p0, :cond_1

    .line 866
    invoke-virtual {p0}, Landroid/telephony/CellInfoGsm;->getCellIdentity()Landroid/telephony/CellIdentityGsm;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 869
    :cond_0
    invoke-virtual {p0}, Landroid/telephony/CellInfoGsm;->getCellIdentity()Landroid/telephony/CellIdentityGsm;

    move-result-object v0

    const/4 v1, 0x1

    .line 870
    invoke-virtual {v0}, Landroid/telephony/CellIdentityGsm;->getMcc()I

    move-result v3

    invoke-virtual {v0}, Landroid/telephony/CellIdentityGsm;->getMnc()I

    move-result v4

    invoke-virtual {v0}, Landroid/telephony/CellIdentityGsm;->getLac()I

    move-result v5

    .line 871
    invoke-virtual {v0}, Landroid/telephony/CellIdentityGsm;->getCid()I

    move-result v6

    .line 872
    invoke-virtual {p0}, Landroid/telephony/CellInfoGsm;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthGsm;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/CellSignalStrengthGsm;->getDbm()I

    move-result v7

    move v2, p1

    .line 870
    invoke-static/range {v1 .. v7}, Lcom/autonavi/aps/amapapi/restruct/e;->a(IZIIIII)Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object p1

    .line 874
    invoke-virtual {p0}, Landroid/telephony/CellInfoGsm;->getCellIdentity()Landroid/telephony/CellIdentityGsm;

    move-result-object v0

    invoke-static {v0}, Lio/dcloud/b$$ExternalSyntheticApiModelOutline0;->m(Landroid/telephony/CellIdentityGsm;)I

    move-result v0

    iput v0, p1, Lcom/autonavi/aps/amapapi/restruct/d;->o:I

    .line 875
    invoke-virtual {p0}, Landroid/telephony/CellInfoGsm;->getCellIdentity()Landroid/telephony/CellIdentityGsm;

    move-result-object v0

    invoke-static {v0}, Lio/dcloud/b$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/telephony/CellIdentityGsm;)I

    move-result v0

    iput v0, p1, Lcom/autonavi/aps/amapapi/restruct/d;->p:I

    .line 876
    invoke-virtual {p0}, Landroid/telephony/CellInfoGsm;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthGsm;

    move-result-object v0

    invoke-static {v0}, Lio/dcloud/b$$ExternalSyntheticApiModelOutline0;->m(Landroid/telephony/CellSignalStrengthGsm;)I

    move-result v0

    iput v0, p1, Lcom/autonavi/aps/amapapi/restruct/d;->q:I

    .line 877
    invoke-virtual {p0}, Landroid/telephony/CellInfoGsm;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthGsm;

    move-result-object p0

    invoke-virtual {p0}, Landroid/telephony/CellSignalStrengthGsm;->getDbm()I

    move-result p0

    iput p0, p1, Lcom/autonavi/aps/amapapi/restruct/d;->s:I

    return-object p1

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static a(Landroid/telephony/CellInfoLte;Z)Lcom/autonavi/aps/amapapi/restruct/d;
    .locals 8

    if-eqz p0, :cond_2

    .line 909
    invoke-virtual {p0}, Landroid/telephony/CellInfoLte;->getCellIdentity()Landroid/telephony/CellIdentityLte;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 912
    :cond_0
    invoke-virtual {p0}, Landroid/telephony/CellInfoLte;->getCellIdentity()Landroid/telephony/CellIdentityLte;

    move-result-object v0

    const/4 v1, 0x3

    .line 913
    invoke-virtual {v0}, Landroid/telephony/CellIdentityLte;->getMcc()I

    move-result v3

    invoke-virtual {v0}, Landroid/telephony/CellIdentityLte;->getMnc()I

    move-result v4

    .line 914
    invoke-virtual {v0}, Landroid/telephony/CellIdentityLte;->getTac()I

    move-result v5

    .line 915
    invoke-virtual {v0}, Landroid/telephony/CellIdentityLte;->getCi()I

    move-result v6

    .line 916
    invoke-virtual {p0}, Landroid/telephony/CellInfoLte;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthLte;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/CellSignalStrengthLte;->getDbm()I

    move-result v7

    move v2, p1

    .line 913
    invoke-static/range {v1 .. v7}, Lcom/autonavi/aps/amapapi/restruct/e;->a(IZIIIII)Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object p1

    .line 921
    invoke-virtual {v0}, Landroid/telephony/CellIdentityLte;->getPci()I

    move-result v1

    iput v1, p1, Lcom/autonavi/aps/amapapi/restruct/d;->o:I

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    if-lt v1, v2, :cond_1

    .line 925
    invoke-static {v0}, Lio/dcloud/b$$ExternalSyntheticApiModelOutline0;->m(Landroid/telephony/CellIdentityLte;)I

    move-result v0

    iput v0, p1, Lcom/autonavi/aps/amapapi/restruct/d;->p:I

    .line 927
    :cond_1
    invoke-virtual {p0}, Landroid/telephony/CellInfoLte;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthLte;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/CellSignalStrengthLte;->getTimingAdvance()I

    move-result v0

    iput v0, p1, Lcom/autonavi/aps/amapapi/restruct/d;->q:I

    .line 928
    invoke-virtual {p0}, Landroid/telephony/CellInfoLte;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthLte;

    move-result-object p0

    invoke-virtual {p0}, Landroid/telephony/CellSignalStrengthLte;->getDbm()I

    move-result p0

    iput p0, p1, Lcom/autonavi/aps/amapapi/restruct/d;->s:I

    return-object p1

    :cond_2
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static a(Landroid/telephony/CellInfoNr;Z)Lcom/autonavi/aps/amapapi/restruct/d;
    .locals 14

    if-eqz p0, :cond_4

    .line 940
    invoke-static {p0}, Lio/dcloud/b$$ExternalSyntheticApiModelOutline0;->m(Landroid/telephony/CellInfoNr;)Landroid/telephony/CellIdentity;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 943
    :cond_0
    invoke-static {p0}, Lio/dcloud/b$$ExternalSyntheticApiModelOutline0;->m(Landroid/telephony/CellInfoNr;)Landroid/telephony/CellIdentity;

    move-result-object v0

    invoke-static {v0}, Lio/dcloud/b$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/Object;)Landroid/telephony/CellIdentityNr;

    move-result-object v0

    .line 944
    invoke-static {v0}, Lio/dcloud/b$$ExternalSyntheticApiModelOutline0;->m(Landroid/telephony/CellIdentityNr;)I

    move-result v1

    const v2, 0x7fffffff

    const/4 v3, 0x0

    if-ne v1, v2, :cond_1

    const-string v2, "HUAWEI"

    .line 945
    sget-object v4, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "getHwTac"

    :try_start_0
    new-array v4, v3, [Ljava/lang/Object;

    .line 948
    invoke-static {v0, v2, v4}, Lcom/autonavi/aps/amapapi/utils/f;->b(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    .line 950
    invoke-virtual {v2}, Ljava/lang/Throwable;->printStackTrace()V

    .line 953
    :cond_1
    :goto_0
    invoke-static {v0}, Lio/dcloud/b$$ExternalSyntheticApiModelOutline0;->m(Landroid/telephony/CellIdentityNr;)J

    move-result-wide v4

    .line 957
    :try_start_1
    invoke-static {v0}, Lio/dcloud/b$$ExternalSyntheticApiModelOutline0;->m(Landroid/telephony/CellIdentityNr;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 958
    :try_start_2
    invoke-static {v0}, Lio/dcloud/b$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/telephony/CellIdentityNr;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move v9, v2

    move v10, v3

    goto :goto_2

    :catchall_1
    move-exception v6

    goto :goto_1

    :catchall_2
    move-exception v6

    const/4 v2, 0x0

    .line 960
    :goto_1
    invoke-virtual {v6}, Ljava/lang/Throwable;->printStackTrace()V

    move v9, v2

    const/4 v10, 0x0

    .line 963
    :goto_2
    invoke-static {p0}, Lio/dcloud/b$$ExternalSyntheticApiModelOutline0;->m(Landroid/telephony/CellInfoNr;)Landroid/telephony/CellSignalStrength;

    move-result-object v2

    invoke-static {v2}, Lio/dcloud/b$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/Object;)Landroid/telephony/CellSignalStrengthNr;

    move-result-object v2

    .line 964
    invoke-static {v2}, Lio/dcloud/b$$ExternalSyntheticApiModelOutline0;->m(Landroid/telephony/CellSignalStrengthNr;)I

    move-result v13

    const/4 v7, 0x5

    .line 966
    invoke-static {v0}, Lio/dcloud/b$$ExternalSyntheticApiModelOutline0;->m(Landroid/telephony/CellIdentityNr;)I

    move-result v11

    const/4 v12, 0x0

    move v8, p1

    .line 965
    invoke-static/range {v7 .. v13}, Lcom/autonavi/aps/amapapi/restruct/e;->a(IZIIIII)Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object p1

    .line 969
    iput-wide v4, p1, Lcom/autonavi/aps/amapapi/restruct/d;->e:J

    const v2, 0xffffff

    const v3, 0xffff

    if-le v1, v2, :cond_2

    .line 971
    iput v3, p1, Lcom/autonavi/aps/amapapi/restruct/d;->c:I

    goto :goto_3

    :cond_2
    if-le v1, v3, :cond_3

    .line 974
    iput v3, p1, Lcom/autonavi/aps/amapapi/restruct/d;->c:I

    .line 976
    iput v1, p1, Lcom/autonavi/aps/amapapi/restruct/d;->q:I

    goto :goto_3

    .line 978
    :cond_3
    iput v1, p1, Lcom/autonavi/aps/amapapi/restruct/d;->c:I

    .line 981
    :goto_3
    invoke-static {v0}, Lio/dcloud/b$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/telephony/CellIdentityNr;)I

    move-result v1

    iput v1, p1, Lcom/autonavi/aps/amapapi/restruct/d;->o:I

    .line 982
    invoke-static {v0}, Lio/dcloud/b$$ExternalSyntheticApiModelOutline0;->m$2(Landroid/telephony/CellIdentityNr;)I

    move-result v0

    iput v0, p1, Lcom/autonavi/aps/amapapi/restruct/d;->p:I

    .line 983
    invoke-static {p0}, Lio/dcloud/b$$ExternalSyntheticApiModelOutline0;->m(Landroid/telephony/CellInfoNr;)Landroid/telephony/CellSignalStrength;

    move-result-object p0

    invoke-virtual {p0}, Landroid/telephony/CellSignalStrength;->getDbm()I

    move-result p0

    iput p0, p1, Lcom/autonavi/aps/amapapi/restruct/d;->s:I

    return-object p1

    :cond_4
    :goto_4
    const/4 p0, 0x0

    return-object p0
.end method

.method private static a(Landroid/telephony/CellInfoWcdma;Z)Lcom/autonavi/aps/amapapi/restruct/d;
    .locals 8

    if-eqz p0, :cond_1

    .line 888
    invoke-virtual {p0}, Landroid/telephony/CellInfoWcdma;->getCellIdentity()Landroid/telephony/CellIdentityWcdma;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 891
    :cond_0
    invoke-virtual {p0}, Landroid/telephony/CellInfoWcdma;->getCellIdentity()Landroid/telephony/CellIdentityWcdma;

    move-result-object v0

    const/4 v1, 0x4

    .line 892
    invoke-virtual {v0}, Landroid/telephony/CellIdentityWcdma;->getMcc()I

    move-result v3

    invoke-virtual {v0}, Landroid/telephony/CellIdentityWcdma;->getMnc()I

    move-result v4

    .line 893
    invoke-virtual {v0}, Landroid/telephony/CellIdentityWcdma;->getLac()I

    move-result v5

    .line 894
    invoke-virtual {v0}, Landroid/telephony/CellIdentityWcdma;->getCid()I

    move-result v6

    invoke-virtual {p0}, Landroid/telephony/CellInfoWcdma;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthWcdma;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/CellSignalStrengthWcdma;->getDbm()I

    move-result v7

    move v2, p1

    .line 892
    invoke-static/range {v1 .. v7}, Lcom/autonavi/aps/amapapi/restruct/e;->a(IZIIIII)Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object p1

    .line 895
    invoke-virtual {v0}, Landroid/telephony/CellIdentityWcdma;->getPsc()I

    move-result v0

    iput v0, p1, Lcom/autonavi/aps/amapapi/restruct/d;->o:I

    .line 897
    invoke-virtual {p0}, Landroid/telephony/CellInfoWcdma;->getCellIdentity()Landroid/telephony/CellIdentityWcdma;

    move-result-object v0

    invoke-static {v0}, Lio/dcloud/b$$ExternalSyntheticApiModelOutline0;->m(Landroid/telephony/CellIdentityWcdma;)I

    move-result v0

    iput v0, p1, Lcom/autonavi/aps/amapapi/restruct/d;->p:I

    .line 898
    invoke-virtual {p0}, Landroid/telephony/CellInfoWcdma;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthWcdma;

    move-result-object p0

    invoke-virtual {p0}, Landroid/telephony/CellSignalStrengthWcdma;->getDbm()I

    move-result p0

    iput p0, p1, Lcom/autonavi/aps/amapapi/restruct/d;->s:I

    return-object p1

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private declared-synchronized a(Landroid/telephony/CellLocation;)V
    .locals 5

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    .line 684
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/j;->a(Landroid/telephony/TelephonyManager;)[Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->a:Ljava/util/ArrayList;

    .line 685
    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 686
    instance-of v1, p1, Landroid/telephony/gsm/GsmCellLocation;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    .line 690
    check-cast p1, Landroid/telephony/gsm/GsmCellLocation;

    .line 691
    new-instance v1, Lcom/autonavi/aps/amapapi/restruct/d;

    invoke-direct {v1, v3, v3}, Lcom/autonavi/aps/amapapi/restruct/d;-><init>(IZ)V

    .line 692
    aget-object v4, v0, v2

    invoke-static {v4}, Lcom/autonavi/aps/amapapi/utils/j;->e(Ljava/lang/String;)I

    move-result v4

    iput v4, v1, Lcom/autonavi/aps/amapapi/restruct/d;->a:I

    .line 693
    aget-object v0, v0, v3

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/j;->e(Ljava/lang/String;)I

    move-result v0

    iput v0, v1, Lcom/autonavi/aps/amapapi/restruct/d;->b:I

    .line 694
    invoke-virtual {p1}, Landroid/telephony/gsm/GsmCellLocation;->getLac()I

    move-result v0

    iput v0, v1, Lcom/autonavi/aps/amapapi/restruct/d;->c:I

    .line 695
    invoke-virtual {p1}, Landroid/telephony/gsm/GsmCellLocation;->getCid()I

    move-result p1

    iput p1, v1, Lcom/autonavi/aps/amapapi/restruct/d;->d:I

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->d:Landroid/telephony/SignalStrength;

    if-eqz p1, :cond_1

    .line 697
    invoke-virtual {p1}, Landroid/telephony/SignalStrength;->getGsmSignalStrength()I

    move-result p1

    const/16 v0, 0x63

    if-ne p1, v0, :cond_0

    const p1, 0x7fffffff

    goto :goto_0

    .line 699
    :cond_0
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/restruct/e;->b(I)I

    move-result p1

    :goto_0
    iput p1, v1, Lcom/autonavi/aps/amapapi/restruct/d;->s:I

    .line 701
    :cond_1
    iput-boolean v2, v1, Lcom/autonavi/aps/amapapi/restruct/d;->r:Z

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->m:Lcom/autonavi/aps/amapapi/restruct/c;

    .line 702
    invoke-virtual {p1, v1}, Lcom/autonavi/aps/amapapi/restruct/c;->a(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->a:Ljava/util/ArrayList;

    .line 703
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 704
    monitor-exit p0

    return-void

    :cond_2
    :try_start_1
    instance-of v1, p1, Landroid/telephony/cdma/CdmaCellLocation;

    if-eqz v1, :cond_4

    .line 708
    check-cast p1, Landroid/telephony/cdma/CdmaCellLocation;

    .line 709
    new-instance v1, Lcom/autonavi/aps/amapapi/restruct/d;

    const/4 v4, 0x2

    invoke-direct {v1, v4, v3}, Lcom/autonavi/aps/amapapi/restruct/d;-><init>(IZ)V

    .line 710
    aget-object v4, v0, v2

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    iput v4, v1, Lcom/autonavi/aps/amapapi/restruct/d;->a:I

    .line 711
    aget-object v0, v0, v3

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, v1, Lcom/autonavi/aps/amapapi/restruct/d;->b:I

    .line 712
    invoke-virtual {p1}, Landroid/telephony/cdma/CdmaCellLocation;->getBaseStationLatitude()I

    move-result v0

    iput v0, v1, Lcom/autonavi/aps/amapapi/restruct/d;->f:I

    .line 713
    invoke-virtual {p1}, Landroid/telephony/cdma/CdmaCellLocation;->getBaseStationLongitude()I

    move-result v0

    iput v0, v1, Lcom/autonavi/aps/amapapi/restruct/d;->g:I

    .line 714
    invoke-virtual {p1}, Landroid/telephony/cdma/CdmaCellLocation;->getSystemId()I

    move-result v0

    iput v0, v1, Lcom/autonavi/aps/amapapi/restruct/d;->h:I

    .line 715
    invoke-virtual {p1}, Landroid/telephony/cdma/CdmaCellLocation;->getNetworkId()I

    move-result v0

    iput v0, v1, Lcom/autonavi/aps/amapapi/restruct/d;->i:I

    .line 716
    invoke-virtual {p1}, Landroid/telephony/cdma/CdmaCellLocation;->getBaseStationId()I

    move-result p1

    iput p1, v1, Lcom/autonavi/aps/amapapi/restruct/d;->j:I

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->d:Landroid/telephony/SignalStrength;

    if-eqz p1, :cond_3

    .line 718
    invoke-virtual {p1}, Landroid/telephony/SignalStrength;->getCdmaDbm()I

    move-result p1

    iput p1, v1, Lcom/autonavi/aps/amapapi/restruct/d;->s:I

    .line 720
    :cond_3
    iput-boolean v2, v1, Lcom/autonavi/aps/amapapi/restruct/d;->r:Z

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->m:Lcom/autonavi/aps/amapapi/restruct/c;

    .line 721
    invoke-virtual {p1, v1}, Lcom/autonavi/aps/amapapi/restruct/c;->a(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->a:Ljava/util/ArrayList;

    .line 722
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 724
    :cond_4
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method static synthetic a(Lcom/autonavi/aps/amapapi/restruct/e;Landroid/telephony/CellLocation;)V
    .locals 0

    .line 55
    invoke-direct {p0, p1}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Landroid/telephony/CellLocation;)V

    return-void
.end method

.method public static a(I)Z
    .locals 1

    if-lez p0, :cond_1

    const/16 v0, 0xf

    if-le p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic a(Lcom/autonavi/aps/amapapi/restruct/e;)Z
    .locals 0

    .line 55
    iget-boolean p0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->v:Z

    return p0
.end method

.method private static b(I)I
    .locals 0

    mul-int/lit8 p0, p0, 0x2

    add-int/lit8 p0, p0, -0x71

    return p0
.end method

.method private b(ZZ)V
    .locals 4

    iget-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->e:Z

    const/4 v1, 0x0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    if-eqz v0, :cond_2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v0, v2, :cond_2

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->h:Landroid/content/Context;

    .line 634
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    if-lt v0, v2, :cond_2

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->q:Landroid/telephony/TelephonyManager$CellInfoCallback;

    if-nez v0, :cond_0

    .line 636
    new-instance v0, Lcom/autonavi/aps/amapapi/restruct/e$a;

    invoke-direct {v0, p0}, Lcom/autonavi/aps/amapapi/restruct/e$a;-><init>(Lcom/autonavi/aps/amapapi/restruct/e;)V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->q:Landroid/telephony/TelephonyManager$CellInfoCallback;

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    .line 639
    invoke-static {}, Lcom/amap/api/col/3sl/md;->a()Lcom/amap/api/col/3sl/md;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/col/3sl/md;->d()Ljava/util/concurrent/Executor;

    move-result-object v2

    iget-object v3, p0, Lcom/autonavi/aps/amapapi/restruct/e;->q:Landroid/telephony/TelephonyManager$CellInfoCallback;

    invoke-static {v0, v2, v3}, Lio/dcloud/b$$ExternalSyntheticApiModelOutline0;->m(Landroid/telephony/TelephonyManager;Ljava/util/concurrent/Executor;Landroid/telephony/TelephonyManager$CellInfoCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v2, "Cgi"

    const-string v3, "refreshCgi"

    .line 642
    invoke-static {v0, v2, v3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    if-nez p2, :cond_1

    if-eqz p1, :cond_2

    :cond_1
    const/4 p1, 0x0

    :goto_1
    iget-boolean p2, p0, Lcom/autonavi/aps/amapapi/restruct/e;->r:Z

    if-nez p2, :cond_2

    const/16 p2, 0x14

    if-ge p1, p2, :cond_2

    const-wide/16 v2, 0x5

    .line 649
    :try_start_1
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_2
    iput-boolean v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->j:Z

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    if-eqz p1, :cond_3

    .line 660
    invoke-virtual {p1}, Landroid/telephony/TelephonyManager;->getNetworkOperator()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->k:Ljava/lang/String;

    .line 661
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_3

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->j:Z

    .line 665
    :cond_3
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->n:J

    return-void
.end method

.method static synthetic b(Lcom/autonavi/aps/amapapi/restruct/e;)Z
    .locals 0

    .line 55
    iget-boolean p0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->u:Z

    return p0
.end method

.method static synthetic c(Lcom/autonavi/aps/amapapi/restruct/e;)J
    .locals 2

    .line 55
    iget-wide v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->n:J

    return-wide v0
.end method

.method static synthetic d(Lcom/autonavi/aps/amapapi/restruct/e;)Z
    .locals 1

    const/4 v0, 0x1

    .line 55
    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->r:Z

    return v0
.end method

.method static synthetic e(Lcom/autonavi/aps/amapapi/restruct/e;)Landroid/telephony/CellLocation;
    .locals 0

    .line 55
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/e;->v()Landroid/telephony/CellLocation;

    move-result-object p0

    return-object p0
.end method

.method static synthetic f(Lcom/autonavi/aps/amapapi/restruct/e;)Ljava/util/List;
    .locals 0

    .line 55
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/e;->w()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic g(Lcom/autonavi/aps/amapapi/restruct/e;)Lcom/autonavi/aps/amapapi/c;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->x:Lcom/autonavi/aps/amapapi/c;

    return-object p0
.end method

.method private o()V
    .locals 1

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    if-nez v0, :cond_0

    return-void

    .line 289
    :cond_0
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/e;->p()V

    return-void
.end method

.method private p()V
    .locals 8

    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->c:Landroid/telephony/PhoneStateListener;

    if-nez v0, :cond_0

    .line 333
    new-instance v0, Lcom/autonavi/aps/amapapi/restruct/e$b;

    invoke-direct {v0, p0}, Lcom/autonavi/aps/amapapi/restruct/e$b;-><init>(Lcom/autonavi/aps/amapapi/restruct/e;)V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->c:Landroid/telephony/PhoneStateListener;

    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "hasFineLocPerm"

    const-string v2, "hasNoFineLocPerm"

    const-string v3, "android.permission.ACCESS_FINE_LOCATION"

    const/16 v4, 0x150

    const/16 v5, 0x1f

    if-lt v0, v5, :cond_2

    :try_start_1
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->h:Landroid/content/Context;

    .line 339
    invoke-static {v0, v3}, Lio/dcloud/WebAppActivity$$ExternalSyntheticApiModelOutline0;->m(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_1

    iput-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->t:Ljava/lang/String;

    .line 342
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->b()V

    goto :goto_0

    :cond_1
    iput-object v2, p0, Lcom/autonavi/aps/amapapi/restruct/e;->t:Ljava/lang/String;

    .line 345
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->b()V

    const/16 v4, 0x140

    goto :goto_0

    .line 348
    :cond_2
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->b()V

    :goto_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v6, 0x1

    if-lt v0, v5, :cond_8

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->h:Landroid/content/Context;

    const-string v5, "android.permission.READ_PHONE_STATE"

    .line 354
    invoke-static {v0, v5}, Lio/dcloud/WebAppActivity$$ExternalSyntheticApiModelOutline0;->m(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    const/4 v5, 0x0

    if-nez v0, :cond_3

    const/4 v0, 0x1

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    :goto_1
    iget-object v7, p0, Lcom/autonavi/aps/amapapi/restruct/e;->h:Landroid/content/Context;

    .line 355
    invoke-static {v7, v3}, Lio/dcloud/WebAppActivity$$ExternalSyntheticApiModelOutline0;->m(Landroid/content/Context;Ljava/lang/String;)I

    move-result v3

    if-nez v3, :cond_4

    const/4 v5, 0x1

    :cond_4
    if-eqz v0, :cond_5

    if-eqz v5, :cond_5

    or-int/lit16 v4, v4, 0x400

    .line 360
    :cond_5
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->b()V

    if-eqz v0, :cond_6

    const-string v0, "hasReadPhoneStatePerm"

    goto :goto_2

    :cond_6
    const-string v0, "hasNoReadPhoneStatePerm"

    :goto_2
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->s:Ljava/lang/String;

    if-eqz v5, :cond_7

    goto :goto_3

    :cond_7
    move-object v1, v2

    :goto_3
    iput-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->t:Ljava/lang/String;

    .line 364
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->b()V

    goto :goto_4

    .line 366
    :cond_8
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->b()V

    or-int/lit16 v4, v4, 0x400

    :goto_4
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->c:Landroid/telephony/PhoneStateListener;

    if-eqz v0, :cond_9

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    .line 371
    invoke-virtual {v1, v0, v4}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    iput-boolean v6, p0, Lcom/autonavi/aps/amapapi/restruct/e;->w:Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :cond_9
    return-void

    :catch_0
    move-exception v0

    .line 375
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method private q()I
    .locals 1

    .line 459
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/restruct/e;->e()Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 462
    iget v0, v0, Lcom/autonavi/aps/amapapi/restruct/d;->l:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private r()Landroid/telephony/CellLocation;
    .locals 4

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 486
    :try_start_0
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getCellLocation()Landroid/telephony/CellLocation;

    move-result-object v0

    .line 487
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    iput-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->g:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    iput-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->g:Ljava/lang/String;

    const-string v2, "CgiManager"

    const-string v3, "getCellLocation"

    .line 494
    invoke-static {v0, v2, v3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :catch_0
    move-exception v0

    .line 491
    invoke-virtual {v0}, Ljava/lang/SecurityException;->getMessage()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->g:Ljava/lang/String;

    :cond_0
    :goto_0
    return-object v1
.end method

.method private s()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/telephony/CellInfo;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    if-eqz v0, :cond_0

    .line 511
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getAllCellInfo()Ljava/util/List;

    move-result-object v0

    .line 512
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private t()Z
    .locals 6

    iget-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->e:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 537
    :cond_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/autonavi/aps/amapapi/restruct/e;->n:J

    sub-long/2addr v2, v4

    const-wide/32 v4, 0xafc8

    cmp-long v0, v2, v4

    if-gez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    :goto_0
    return v1
.end method

.method private u()V
    .locals 3

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->c:Landroid/telephony/PhoneStateListener;

    if-eqz v1, :cond_0

    const/4 v2, 0x0

    .line 557
    :try_start_0
    invoke-virtual {v0, v1, v2}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    iput-boolean v2, p0, Lcom/autonavi/aps/amapapi/restruct/e;->w:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "CgiManager"

    const-string v2, "destroy"

    .line 561
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->c:Landroid/telephony/PhoneStateListener;

    return-void
.end method

.method private v()Landroid/telephony/CellLocation;
    .locals 1

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 676
    :cond_0
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/e;->r()Landroid/telephony/CellLocation;

    move-result-object v0

    return-object v0
.end method

.method private w()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/telephony/CellInfo;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 737
    :try_start_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->c()I

    move-result v1

    const/16 v2, 0x12

    if-ge v1, v2, :cond_0

    return-object v0

    :cond_0
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_1

    return-object v0

    .line 745
    :cond_1
    :try_start_1
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/e;->s()Ljava/util/List;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->g:Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catch_0
    move-exception v2

    goto :goto_0

    :catch_1
    move-exception v2

    move-object v1, v0

    .line 748
    :goto_0
    :try_start_3
    invoke-virtual {v2}, Ljava/lang/SecurityException;->getMessage()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/autonavi/aps/amapapi/restruct/e;->g:Ljava/lang/String;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_1
    return-object v1

    :catchall_0
    move-exception v1

    const-string v2, "Cgi"

    const-string v3, "getNewCells"

    .line 756
    invoke-static {v1, v2, v3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public final a()Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/amap/api/col/3sl/nl;",
            ">;"
        }
    .end annotation

    .line 154
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 155
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/e;->s()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_7

    .line 169
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/CellInfo;

    .line 170
    instance-of v3, v2, Landroid/telephony/CellInfoCdma;

    const/4 v4, 0x1

    if-eqz v3, :cond_1

    .line 171
    move-object v3, v2

    check-cast v3, Landroid/telephony/CellInfoCdma;

    .line 172
    invoke-virtual {v3}, Landroid/telephony/CellInfoCdma;->getCellIdentity()Landroid/telephony/CellIdentityCdma;

    move-result-object v5

    .line 173
    new-instance v6, Lcom/amap/api/col/3sl/nm;

    invoke-virtual {v2}, Landroid/telephony/CellInfo;->isRegistered()Z

    move-result v2

    invoke-direct {v6, v2, v4}, Lcom/amap/api/col/3sl/nm;-><init>(ZZ)V

    .line 174
    invoke-virtual {v5}, Landroid/telephony/CellIdentityCdma;->getLatitude()I

    move-result v2

    iput v2, v6, Lcom/amap/api/col/3sl/nm;->m:I

    .line 175
    invoke-virtual {v5}, Landroid/telephony/CellIdentityCdma;->getLongitude()I

    move-result v2

    iput v2, v6, Lcom/amap/api/col/3sl/nm;->n:I

    .line 176
    invoke-virtual {v5}, Landroid/telephony/CellIdentityCdma;->getSystemId()I

    move-result v2

    iput v2, v6, Lcom/amap/api/col/3sl/nm;->j:I

    .line 177
    invoke-virtual {v5}, Landroid/telephony/CellIdentityCdma;->getNetworkId()I

    move-result v2

    iput v2, v6, Lcom/amap/api/col/3sl/nm;->k:I

    .line 178
    invoke-virtual {v5}, Landroid/telephony/CellIdentityCdma;->getBasestationId()I

    move-result v2

    iput v2, v6, Lcom/amap/api/col/3sl/nm;->l:I

    .line 179
    invoke-virtual {v3}, Landroid/telephony/CellInfoCdma;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthCdma;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/CellSignalStrengthCdma;->getAsuLevel()I

    move-result v2

    iput v2, v6, Lcom/amap/api/col/3sl/nm;->d:I

    .line 180
    invoke-virtual {v3}, Landroid/telephony/CellInfoCdma;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthCdma;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/CellSignalStrengthCdma;->getCdmaDbm()I

    move-result v2

    iput v2, v6, Lcom/amap/api/col/3sl/nm;->c:I

    .line 182
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 183
    :cond_1
    instance-of v3, v2, Landroid/telephony/CellInfoGsm;

    const/16 v5, 0x18

    if-eqz v3, :cond_3

    .line 184
    move-object v3, v2

    check-cast v3, Landroid/telephony/CellInfoGsm;

    .line 185
    invoke-virtual {v3}, Landroid/telephony/CellInfoGsm;->getCellIdentity()Landroid/telephony/CellIdentityGsm;

    move-result-object v6

    .line 186
    new-instance v7, Lcom/amap/api/col/3sl/nn;

    invoke-virtual {v2}, Landroid/telephony/CellInfo;->isRegistered()Z

    move-result v2

    invoke-direct {v7, v2, v4}, Lcom/amap/api/col/3sl/nn;-><init>(ZZ)V

    .line 187
    invoke-virtual {v6}, Landroid/telephony/CellIdentityGsm;->getMcc()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v7, Lcom/amap/api/col/3sl/nn;->a:Ljava/lang/String;

    .line 188
    invoke-virtual {v6}, Landroid/telephony/CellIdentityGsm;->getMnc()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v7, Lcom/amap/api/col/3sl/nn;->b:Ljava/lang/String;

    .line 189
    invoke-virtual {v6}, Landroid/telephony/CellIdentityGsm;->getLac()I

    move-result v2

    iput v2, v7, Lcom/amap/api/col/3sl/nn;->j:I

    .line 190
    invoke-virtual {v6}, Landroid/telephony/CellIdentityGsm;->getCid()I

    move-result v2

    iput v2, v7, Lcom/amap/api/col/3sl/nn;->k:I

    .line 191
    invoke-virtual {v3}, Landroid/telephony/CellInfoGsm;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthGsm;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/CellSignalStrengthGsm;->getDbm()I

    move-result v2

    iput v2, v7, Lcom/amap/api/col/3sl/nn;->c:I

    .line 192
    invoke-virtual {v3}, Landroid/telephony/CellInfoGsm;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthGsm;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/CellSignalStrengthGsm;->getAsuLevel()I

    move-result v2

    iput v2, v7, Lcom/amap/api/col/3sl/nn;->d:I

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v2, v5, :cond_2

    .line 196
    invoke-static {v6}, Lio/dcloud/b$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/telephony/CellIdentityGsm;)I

    move-result v2

    iput v2, v7, Lcom/amap/api/col/3sl/nn;->m:I

    .line 197
    invoke-static {v6}, Lio/dcloud/b$$ExternalSyntheticApiModelOutline0;->m(Landroid/telephony/CellIdentityGsm;)I

    move-result v2

    iput v2, v7, Lcom/amap/api/col/3sl/nn;->n:I

    .line 199
    :cond_2
    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 200
    :cond_3
    instance-of v3, v2, Landroid/telephony/CellInfoLte;

    if-eqz v3, :cond_5

    .line 201
    move-object v3, v2

    check-cast v3, Landroid/telephony/CellInfoLte;

    .line 202
    invoke-virtual {v3}, Landroid/telephony/CellInfoLte;->getCellIdentity()Landroid/telephony/CellIdentityLte;

    move-result-object v4

    .line 203
    new-instance v6, Lcom/amap/api/col/3sl/no;

    invoke-virtual {v2}, Landroid/telephony/CellInfo;->isRegistered()Z

    move-result v2

    invoke-direct {v6, v2}, Lcom/amap/api/col/3sl/no;-><init>(Z)V

    .line 204
    invoke-virtual {v4}, Landroid/telephony/CellIdentityLte;->getMcc()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v6, Lcom/amap/api/col/3sl/no;->a:Ljava/lang/String;

    .line 205
    invoke-virtual {v4}, Landroid/telephony/CellIdentityLte;->getMnc()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v6, Lcom/amap/api/col/3sl/no;->b:Ljava/lang/String;

    .line 206
    invoke-virtual {v4}, Landroid/telephony/CellIdentityLte;->getPci()I

    move-result v2

    iput v2, v6, Lcom/amap/api/col/3sl/no;->l:I

    .line 207
    invoke-virtual {v3}, Landroid/telephony/CellInfoLte;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthLte;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/CellSignalStrengthLte;->getAsuLevel()I

    move-result v2

    iput v2, v6, Lcom/amap/api/col/3sl/no;->d:I

    .line 208
    invoke-virtual {v4}, Landroid/telephony/CellIdentityLte;->getCi()I

    move-result v2

    iput v2, v6, Lcom/amap/api/col/3sl/no;->k:I

    .line 209
    invoke-virtual {v4}, Landroid/telephony/CellIdentityLte;->getTac()I

    move-result v2

    iput v2, v6, Lcom/amap/api/col/3sl/no;->j:I

    .line 210
    invoke-virtual {v3}, Landroid/telephony/CellInfoLte;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthLte;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/CellSignalStrengthLte;->getTimingAdvance()I

    move-result v2

    iput v2, v6, Lcom/amap/api/col/3sl/no;->n:I

    .line 211
    invoke-virtual {v3}, Landroid/telephony/CellInfoLte;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthLte;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/CellSignalStrengthLte;->getDbm()I

    move-result v2

    iput v2, v6, Lcom/amap/api/col/3sl/no;->c:I

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v2, v5, :cond_4

    .line 216
    invoke-static {v4}, Lio/dcloud/b$$ExternalSyntheticApiModelOutline0;->m(Landroid/telephony/CellIdentityLte;)I

    move-result v2

    iput v2, v6, Lcom/amap/api/col/3sl/no;->m:I

    .line 218
    :cond_4
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 222
    :cond_5
    instance-of v3, v2, Landroid/telephony/CellInfoWcdma;

    if-eqz v3, :cond_0

    .line 223
    move-object v3, v2

    check-cast v3, Landroid/telephony/CellInfoWcdma;

    .line 224
    invoke-virtual {v3}, Landroid/telephony/CellInfoWcdma;->getCellIdentity()Landroid/telephony/CellIdentityWcdma;

    move-result-object v6

    .line 226
    new-instance v7, Lcom/amap/api/col/3sl/np;

    invoke-virtual {v2}, Landroid/telephony/CellInfo;->isRegistered()Z

    move-result v2

    invoke-direct {v7, v2, v4}, Lcom/amap/api/col/3sl/np;-><init>(ZZ)V

    .line 227
    invoke-virtual {v6}, Landroid/telephony/CellIdentityWcdma;->getMcc()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v7, Lcom/amap/api/col/3sl/np;->a:Ljava/lang/String;

    .line 228
    invoke-virtual {v6}, Landroid/telephony/CellIdentityWcdma;->getMnc()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v7, Lcom/amap/api/col/3sl/np;->b:Ljava/lang/String;

    .line 229
    invoke-virtual {v6}, Landroid/telephony/CellIdentityWcdma;->getLac()I

    move-result v2

    iput v2, v7, Lcom/amap/api/col/3sl/np;->j:I

    .line 230
    invoke-virtual {v6}, Landroid/telephony/CellIdentityWcdma;->getCid()I

    move-result v2

    iput v2, v7, Lcom/amap/api/col/3sl/np;->k:I

    .line 231
    invoke-virtual {v6}, Landroid/telephony/CellIdentityWcdma;->getPsc()I

    move-result v2

    iput v2, v7, Lcom/amap/api/col/3sl/np;->l:I

    .line 232
    invoke-virtual {v3}, Landroid/telephony/CellInfoWcdma;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthWcdma;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/CellSignalStrengthWcdma;->getAsuLevel()I

    move-result v2

    iput v2, v7, Lcom/amap/api/col/3sl/np;->d:I

    .line 233
    invoke-virtual {v3}, Landroid/telephony/CellInfoWcdma;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthWcdma;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/CellSignalStrengthWcdma;->getDbm()I

    move-result v2

    iput v2, v7, Lcom/amap/api/col/3sl/np;->c:I

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v2, v5, :cond_6

    .line 236
    invoke-static {v6}, Lio/dcloud/b$$ExternalSyntheticApiModelOutline0;->m(Landroid/telephony/CellIdentityWcdma;)I

    move-result v2

    iput v2, v7, Lcom/amap/api/col/3sl/np;->m:I

    .line 238
    :cond_6
    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_7
    return-object v0
.end method

.method public final a(Lcom/autonavi/aps/amapapi/c;)V
    .locals 0

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->x:Lcom/autonavi/aps/amapapi/c;

    return-void
.end method

.method final declared-synchronized a(Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/telephony/CellInfo;",
            ">;)V"
        }
    .end annotation

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->l:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    .line 767
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :cond_0
    if-eqz p1, :cond_a

    .line 769
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-gtz v0, :cond_1

    goto/16 :goto_2

    :cond_1
    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 772
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_8

    .line 773
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/CellInfo;

    if-eqz v2, :cond_7

    .line 778
    invoke-virtual {v2}, Landroid/telephony/CellInfo;->isRegistered()Z

    move-result v4

    .line 779
    instance-of v5, v2, Landroid/telephony/CellInfoCdma;

    if-eqz v5, :cond_2

    .line 780
    check-cast v2, Landroid/telephony/CellInfoCdma;

    .line 781
    invoke-direct {p0, v2, v4}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Landroid/telephony/CellInfoCdma;Z)Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object v2

    goto :goto_1

    .line 782
    :cond_2
    instance-of v5, v2, Landroid/telephony/CellInfoGsm;

    if-eqz v5, :cond_3

    .line 783
    check-cast v2, Landroid/telephony/CellInfoGsm;

    .line 784
    invoke-static {v2, v4}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Landroid/telephony/CellInfoGsm;Z)Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object v2

    goto :goto_1

    .line 785
    :cond_3
    instance-of v5, v2, Landroid/telephony/CellInfoWcdma;

    if-eqz v5, :cond_4

    .line 786
    check-cast v2, Landroid/telephony/CellInfoWcdma;

    .line 787
    invoke-static {v2, v4}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Landroid/telephony/CellInfoWcdma;Z)Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object v2

    goto :goto_1

    .line 788
    :cond_4
    instance-of v5, v2, Landroid/telephony/CellInfoLte;

    if-eqz v5, :cond_5

    .line 789
    check-cast v2, Landroid/telephony/CellInfoLte;

    .line 790
    invoke-static {v2, v4}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Landroid/telephony/CellInfoLte;Z)Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object v2

    goto :goto_1

    :cond_5
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x1d

    if-lt v5, v6, :cond_6

    .line 791
    invoke-static {v2}, Lio/dcloud/b$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    .line 792
    invoke-static {v2}, Lio/dcloud/b$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/Object;)Landroid/telephony/CellInfoNr;

    move-result-object v2

    .line 793
    invoke-static {v2, v4}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Landroid/telephony/CellInfoNr;Z)Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object v2

    goto :goto_1

    :cond_6
    const/4 v2, 0x0

    :goto_1
    if-eqz v2, :cond_7

    iget-object v4, p0, Lcom/autonavi/aps/amapapi/restruct/e;->m:Lcom/autonavi/aps/amapapi/restruct/c;

    .line 796
    invoke-virtual {v4, v2}, Lcom/autonavi/aps/amapapi/restruct/c;->a(Ljava/lang/Object;)V

    iget-object v4, p0, Lcom/autonavi/aps/amapapi/restruct/e;->m:Lcom/autonavi/aps/amapapi/restruct/c;

    .line 797
    invoke-virtual {v4, v2}, Lcom/autonavi/aps/amapapi/restruct/c;->e(Ljava/lang/Object;)J

    move-result-wide v4

    const-wide/32 v6, 0xffff

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v5, v4

    int-to-short v4, v5

    iput-short v4, v2, Lcom/autonavi/aps/amapapi/restruct/d;->m:S

    .line 798
    iput-boolean v3, v2, Lcom/autonavi/aps/amapapi/restruct/d;->r:Z

    iget-object v3, p0, Lcom/autonavi/aps/amapapi/restruct/e;->l:Ljava/util/ArrayList;

    .line 799
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_8
    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->i:Z

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->l:Ljava/util/ArrayList;

    if-eqz p1, :cond_9

    .line 803
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lez p1, :cond_9

    iput-boolean v3, p0, Lcom/autonavi/aps/amapapi/restruct/e;->i:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 806
    :cond_9
    monitor-exit p0

    return-void

    .line 770
    :cond_a
    :goto_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    goto :goto_4

    :goto_3
    throw p1

    :goto_4
    goto :goto_3
.end method

.method public final a(Z)V
    .locals 2

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->m:Lcom/autonavi/aps/amapapi/restruct/c;

    .line 544
    invoke-virtual {v0, p1}, Lcom/autonavi/aps/amapapi/restruct/c;->a(Z)V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->n:J

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->p:Ljava/lang/Object;

    .line 546
    monitor-enter p1

    const/4 v0, 0x1

    :try_start_0
    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->o:Z

    .line 548
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 549
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/e;->u()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->d:Landroid/telephony/SignalStrength;

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    return-void

    :catchall_0
    move-exception v0

    .line 548
    :try_start_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final a(ZZ)V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->h:Landroid/content/Context;

    .line 264
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/j;->a(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->e:Z

    .line 265
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/e;->t()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 266
    invoke-direct {p0, p1, p2}, Lcom/autonavi/aps/amapapi/restruct/e;->b(ZZ)V

    .line 267
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/e;->v()Landroid/telephony/CellLocation;

    move-result-object p1

    .line 268
    invoke-direct {p0, p1}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Landroid/telephony/CellLocation;)V

    .line 269
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/e;->w()Ljava/util/List;

    move-result-object p1

    .line 270
    invoke-virtual {p0, p1}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Ljava/util/List;)V

    :cond_0
    iget-boolean p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->e:Z

    if-eqz p1, :cond_1

    .line 273
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/restruct/e;->j()V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-void

    :catchall_0
    move-exception p1

    const-string p2, "CgiManager"

    const-string v0, "refresh"

    .line 278
    invoke-static {p1, p2, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catch_0
    move-exception p1

    .line 276
    invoke-virtual {p1}, Ljava/lang/SecurityException;->getMessage()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->g:Ljava/lang/String;

    return-void
.end method

.method public final b()V
    .locals 3

    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_4

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->h:Landroid/content/Context;

    const-string v1, "android.permission.ACCESS_FINE_LOCATION"

    .line 303
    invoke-static {v0, v1}, Lio/dcloud/WebAppActivity$$ExternalSyntheticApiModelOutline0;->m(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "hasFineLocPerm"

    goto :goto_0

    :cond_0
    const-string v0, "hasNoFineLocPerm"

    :goto_0
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->h:Landroid/content/Context;

    const-string v2, "android.permission.READ_PHONE_STATE"

    .line 309
    invoke-static {v1, v2}, Lio/dcloud/WebAppActivity$$ExternalSyntheticApiModelOutline0;->m(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "hasReadPhoneStatePerm"

    goto :goto_1

    :cond_1
    const-string v1, "hasNoReadPhoneStatePerm"

    :goto_1
    iget-object v2, p0, Lcom/autonavi/aps/amapapi/restruct/e;->t:Ljava/lang/String;

    .line 314
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/restruct/e;->t:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const/4 v0, 0x1

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    :goto_2
    iget-object v2, p0, Lcom/autonavi/aps/amapapi/restruct/e;->s:Ljava/lang/String;

    .line 317
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/restruct/e;->s:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_3

    :cond_3
    if-eqz v0, :cond_4

    .line 321
    :goto_3
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->b()V

    .line 322
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/e;->p()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_4
    return-void

    .line 326
    :catchall_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->b()V

    return-void
.end method

.method public final b(Z)V
    .locals 1

    iput-boolean p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->u:Z

    iget-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->v:Z

    if-nez v0, :cond_1

    if-eqz p1, :cond_0

    iget-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->w:Z

    if-nez v0, :cond_0

    .line 571
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/e;->p()V

    return-void

    :cond_0
    if-nez p1, :cond_1

    iget-boolean p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->w:Z

    if-eqz p1, :cond_1

    .line 573
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/e;->u()V

    :cond_1
    return-void
.end method

.method public final declared-synchronized c()Ljava/util/ArrayList;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/autonavi/aps/amapapi/restruct/d;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 385
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->a:Ljava/util/ArrayList;

    if-eqz v1, :cond_0

    .line 387
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/autonavi/aps/amapapi/restruct/d;

    .line 388
    invoke-virtual {v2}, Lcom/autonavi/aps/amapapi/restruct/d;->d()Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 391
    :cond_0
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method

.method public final c(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->v:Z

    return-void
.end method

.method public final declared-synchronized d()Ljava/util/ArrayList;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/autonavi/aps/amapapi/restruct/d;",
            ">;"
        }
    .end annotation

    monitor-enter p0

    .line 399
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->l:Ljava/util/ArrayList;

    if-eqz v1, :cond_0

    .line 401
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/autonavi/aps/amapapi/restruct/d;

    .line 402
    invoke-virtual {v2}, Lcom/autonavi/aps/amapapi/restruct/d;->d()Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 405
    :cond_0
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method

.method public final declared-synchronized e()Lcom/autonavi/aps/amapapi/restruct/d;
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->e:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 414
    monitor-exit p0

    return-object v1

    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->a:Ljava/util/ArrayList;

    .line 418
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_1

    const/4 v1, 0x0

    .line 419
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/autonavi/aps/amapapi/restruct/d;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/d;->d()Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    .line 421
    :cond_1
    monitor-exit p0

    return-object v1

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final declared-synchronized f()Lcom/autonavi/aps/amapapi/restruct/d;
    .locals 4

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->e:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 430
    monitor-exit p0

    return-object v1

    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->l:Ljava/util/ArrayList;

    .line 433
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_3

    .line 434
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/autonavi/aps/amapapi/restruct/d;

    .line 435
    iget-boolean v3, v2, Lcom/autonavi/aps/amapapi/restruct/d;->n:Z

    if-eqz v3, :cond_1

    .line 436
    invoke-virtual {v2}, Lcom/autonavi/aps/amapapi/restruct/d;->d()Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    :cond_2
    const/4 v1, 0x0

    .line 440
    :try_start_2
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/autonavi/aps/amapapi/restruct/d;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/d;->d()Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v0

    .line 442
    :cond_3
    monitor-exit p0

    return-object v1

    :catchall_0
    move-exception v0

    monitor-exit p0

    goto :goto_1

    :goto_0
    throw v0

    :goto_1
    goto :goto_0
.end method

.method public final g()I
    .locals 3

    .line 451
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/e;->q()I

    move-result v0

    iget-boolean v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->i:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    or-int/2addr v0, v1

    iget-boolean v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->j:Z

    if-eqz v1, :cond_1

    const/16 v2, 0x8

    :cond_1
    or-int/2addr v0, v2

    return v0
.end method

.method public final h()I
    .locals 1

    .line 473
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/e;->q()I

    move-result v0

    and-int/lit8 v0, v0, 0x3

    return v0
.end method

.method public final i()Landroid/telephony/TelephonyManager;
    .locals 1

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    return-object v0
.end method

.method final declared-synchronized j()V
    .locals 1

    monitor-enter p0

    const/4 v0, 0x0

    :try_start_0
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->g:Ljava/lang/String;

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->a:Ljava/util/ArrayList;

    .line 818
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->l:Ljava/util/ArrayList;

    .line 819
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->i:Z

    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->j:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 822
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final k()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->g:Ljava/lang/String;

    return-object v0
.end method

.method public final l()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->k:Ljava/lang/String;

    return-object v0
.end method

.method public final declared-synchronized m()Ljava/lang/String;
    .locals 7

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->e:Z

    if-eqz v0, :cond_0

    .line 1049
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/restruct/e;->j()V

    :cond_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 1052
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    goto :goto_0

    .line 1054
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 1056
    :goto_0
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/restruct/e;->h()I

    move-result v0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_2

    goto :goto_2

    :cond_2
    const/4 v0, 0x1

    :goto_1
    iget-object v3, p0, Lcom/autonavi/aps/amapapi/restruct/e;->a:Ljava/util/ArrayList;

    .line 1059
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v0, v3, :cond_3

    iget-object v3, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    const-string v4, "#"

    .line 1060
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/autonavi/aps/amapapi/restruct/e;->a:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/autonavi/aps/amapapi/restruct/d;

    iget v4, v4, Lcom/autonavi/aps/amapapi/restruct/d;->b:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    const-string v4, "|"

    .line 1061
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/autonavi/aps/amapapi/restruct/e;->a:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/autonavi/aps/amapapi/restruct/d;

    iget v4, v4, Lcom/autonavi/aps/amapapi/restruct/d;->c:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    const-string v4, "|"

    .line 1062
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/autonavi/aps/amapapi/restruct/e;->a:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/autonavi/aps/amapapi/restruct/d;

    iget v4, v4, Lcom/autonavi/aps/amapapi/restruct/d;->d:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3
    :goto_2
    const/4 v0, 0x1

    :goto_3
    iget-object v3, p0, Lcom/autonavi/aps/amapapi/restruct/e;->l:Ljava/util/ArrayList;

    .line 1068
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v0, v3, :cond_7

    iget-object v3, p0, Lcom/autonavi/aps/amapapi/restruct/e;->l:Ljava/util/ArrayList;

    .line 1069
    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/autonavi/aps/amapapi/restruct/d;

    .line 1070
    iget v4, v3, Lcom/autonavi/aps/amapapi/restruct/d;->l:I

    if-eq v4, v2, :cond_5

    iget v4, v3, Lcom/autonavi/aps/amapapi/restruct/d;->l:I

    const/4 v5, 0x3

    if-eq v4, v5, :cond_5

    iget v4, v3, Lcom/autonavi/aps/amapapi/restruct/d;->l:I

    const/4 v5, 0x4

    if-eq v4, v5, :cond_5

    iget v4, v3, Lcom/autonavi/aps/amapapi/restruct/d;->l:I

    const/4 v5, 0x5

    if-ne v4, v5, :cond_4

    goto :goto_4

    .line 1077
    :cond_4
    iget v4, v3, Lcom/autonavi/aps/amapapi/restruct/d;->l:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_6

    iget-object v4, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    const-string v5, "#"

    .line 1078
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v3, Lcom/autonavi/aps/amapapi/restruct/d;->l:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    const-string v5, "|"

    .line 1079
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v3, Lcom/autonavi/aps/amapapi/restruct/d;->a:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    const-string v5, "|"

    .line 1080
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v3, Lcom/autonavi/aps/amapapi/restruct/d;->h:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    const-string v5, "|"

    .line 1081
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v3, Lcom/autonavi/aps/amapapi/restruct/d;->i:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    const-string v5, "|"

    .line 1082
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v3, Lcom/autonavi/aps/amapapi/restruct/d;->j:I

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_5

    :cond_5
    :goto_4
    iget-object v4, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    const-string v5, "#"

    .line 1072
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v3, Lcom/autonavi/aps/amapapi/restruct/d;->l:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    const-string v5, "|"

    .line 1073
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v3, Lcom/autonavi/aps/amapapi/restruct/d;->a:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    const-string v5, "|"

    .line 1074
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v3, Lcom/autonavi/aps/amapapi/restruct/d;->b:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    const-string v5, "|"

    .line 1075
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v3, Lcom/autonavi/aps/amapapi/restruct/d;->c:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    const-string v5, "|"

    .line 1076
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/autonavi/aps/amapapi/restruct/d;->a()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    :cond_6
    :goto_5
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_3

    :cond_7
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    .line 1085
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_8

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    .line 1086
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    :cond_8
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    .line 1088
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    goto :goto_7

    :goto_6
    throw v0

    :goto_7
    goto :goto_6
.end method

.method public final n()Z
    .locals 3

    const/4 v0, 0x1

    :try_start_0
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    if-eqz v1, :cond_1

    .line 1106
    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getSimOperator()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    return v0

    :cond_0
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    .line 1110
    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getSimCountryIso()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_1

    return v0

    :catchall_0
    :cond_1
    :try_start_1
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->h:Landroid/content/Context;

    .line 1120
    invoke-static {v1}, Lcom/autonavi/aps/amapapi/utils/j;->c(Landroid/content/Context;)Landroid/net/NetworkInfo;

    move-result-object v1

    .line 1121
    invoke-static {v1}, Lcom/autonavi/aps/amapapi/utils/j;->a(Landroid/net/NetworkInfo;)I

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v1, :cond_2

    const/4 v2, 0x4

    if-eq v1, v2, :cond_2

    const/4 v2, 0x2

    if-eq v1, v2, :cond_2

    const/4 v2, 0x5

    if-eq v1, v2, :cond_2

    const/4 v2, 0x3

    if-ne v1, v2, :cond_3

    :cond_2
    return v0

    :catchall_1
    :cond_3
    const/4 v0, 0x0

    return v0
.end method

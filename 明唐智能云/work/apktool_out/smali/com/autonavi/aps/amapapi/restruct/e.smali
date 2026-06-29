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

.field private u:Lcom/autonavi/aps/amapapi/c;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;)V
    .locals 4

    .line 350
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 69
    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->i:Z

    .line 73
    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->j:Z

    .line 77
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->a:Ljava/util/ArrayList;

    const/4 v1, 0x0

    .line 78
    iput-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->k:Ljava/lang/String;

    .line 82
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/autonavi/aps/amapapi/restruct/e;->l:Ljava/util/ArrayList;

    .line 83
    iput-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    .line 87
    iput-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->m:Lcom/autonavi/aps/amapapi/restruct/c;

    const-wide/16 v2, 0x0

    .line 91
    iput-wide v2, p0, Lcom/autonavi/aps/amapapi/restruct/e;->n:J

    .line 92
    iput-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->c:Landroid/telephony/PhoneStateListener;

    .line 97
    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->o:Z

    .line 98
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Lcom/autonavi/aps/amapapi/restruct/e;->p:Ljava/lang/Object;

    .line 104
    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->r:Z

    .line 105
    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->e:Z

    .line 106
    iput-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    .line 114
    iput-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->s:Ljava/lang/String;

    .line 118
    iput-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->t:Ljava/lang/String;

    .line 124
    iput-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->g:Ljava/lang/String;

    .line 356
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->h:Landroid/content/Context;

    .line 357
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    if-nez v0, :cond_0

    const-string v0, "phone"

    .line 358
    invoke-static {p1, v0}, Lcom/autonavi/aps/amapapi/utils/i;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    .line 361
    :cond_0
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/e;->o()V

    .line 362
    new-instance v0, Lcom/autonavi/aps/amapapi/restruct/c;

    const-string v1, "cellAge"

    invoke-direct {v0, p1, v1, p2}, Lcom/autonavi/aps/amapapi/restruct/c;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->m:Lcom/autonavi/aps/amapapi/restruct/c;

    .line 363
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/c;->a()V

    return-void
.end method

.method static synthetic a(Lcom/autonavi/aps/amapapi/restruct/e;)J
    .locals 2

    .line 55
    iget-wide v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->n:J

    return-wide v0
.end method

.method static synthetic a(Lcom/autonavi/aps/amapapi/restruct/e;J)J
    .locals 0

    .line 55
    iput-wide p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->n:J

    return-wide p1
.end method

.method private static a(IZIIIII)Lcom/autonavi/aps/amapapi/restruct/d;
    .locals 1

    .line 960
    new-instance v0, Lcom/autonavi/aps/amapapi/restruct/d;

    invoke-direct {v0, p0, p1}, Lcom/autonavi/aps/amapapi/restruct/d;-><init>(IZ)V

    .line 961
    iput p2, v0, Lcom/autonavi/aps/amapapi/restruct/d;->a:I

    .line 962
    iput p3, v0, Lcom/autonavi/aps/amapapi/restruct/d;->b:I

    .line 963
    iput p4, v0, Lcom/autonavi/aps/amapapi/restruct/d;->c:I

    .line 964
    iput p5, v0, Lcom/autonavi/aps/amapapi/restruct/d;->d:I

    .line 965
    iput p6, v0, Lcom/autonavi/aps/amapapi/restruct/d;->k:I

    return-object v0
.end method

.method private a(Landroid/telephony/CellInfoCdma;Z)Lcom/autonavi/aps/amapapi/restruct/d;
    .locals 11

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 921
    invoke-virtual {p1}, Landroid/telephony/CellInfoCdma;->getCellIdentity()Landroid/telephony/CellIdentityCdma;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 924
    :cond_0
    invoke-virtual {p1}, Landroid/telephony/CellInfoCdma;->getCellIdentity()Landroid/telephony/CellIdentityCdma;

    move-result-object v1

    .line 925
    invoke-virtual {v1}, Landroid/telephony/CellIdentityCdma;->getSystemId()I

    move-result v2

    if-lez v2, :cond_1

    invoke-virtual {v1}, Landroid/telephony/CellIdentityCdma;->getNetworkId()I

    move-result v2

    if-ltz v2, :cond_1

    invoke-virtual {v1}, Landroid/telephony/CellIdentityCdma;->getBasestationId()I

    move-result v1

    if-ltz v1, :cond_1

    .line 926
    invoke-virtual {p1}, Landroid/telephony/CellInfoCdma;->getCellIdentity()Landroid/telephony/CellIdentityCdma;

    move-result-object v0

    .line 927
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    invoke-static {v1}, Lcom/autonavi/aps/amapapi/utils/i;->a(Landroid/telephony/TelephonyManager;)[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    .line 931
    :try_start_0
    aget-object v3, v1, v2

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v4, 0x1

    .line 932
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

    .line 935
    invoke-virtual {p1}, Landroid/telephony/CellInfoCdma;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthCdma;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/CellSignalStrengthCdma;->getCdmaDbm()I

    move-result v10

    move v5, p2

    .line 934
    invoke-static/range {v4 .. v10}, Lcom/autonavi/aps/amapapi/restruct/e;->a(IZIIIII)Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object p2

    .line 936
    invoke-virtual {v0}, Landroid/telephony/CellIdentityCdma;->getSystemId()I

    move-result v1

    iput v1, p2, Lcom/autonavi/aps/amapapi/restruct/d;->h:I

    .line 937
    invoke-virtual {v0}, Landroid/telephony/CellIdentityCdma;->getNetworkId()I

    move-result v1

    iput v1, p2, Lcom/autonavi/aps/amapapi/restruct/d;->i:I

    .line 938
    invoke-virtual {v0}, Landroid/telephony/CellIdentityCdma;->getBasestationId()I

    move-result v1

    iput v1, p2, Lcom/autonavi/aps/amapapi/restruct/d;->j:I

    .line 939
    invoke-virtual {v0}, Landroid/telephony/CellIdentityCdma;->getLatitude()I

    move-result v1

    iput v1, p2, Lcom/autonavi/aps/amapapi/restruct/d;->f:I

    .line 940
    invoke-virtual {v0}, Landroid/telephony/CellIdentityCdma;->getLongitude()I

    move-result v0

    iput v0, p2, Lcom/autonavi/aps/amapapi/restruct/d;->g:I

    .line 941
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

    .line 791
    invoke-virtual {p0}, Landroid/telephony/CellInfoGsm;->getCellIdentity()Landroid/telephony/CellIdentityGsm;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 794
    :cond_0
    invoke-virtual {p0}, Landroid/telephony/CellInfoGsm;->getCellIdentity()Landroid/telephony/CellIdentityGsm;

    move-result-object v0

    const/4 v1, 0x1

    .line 795
    invoke-virtual {v0}, Landroid/telephony/CellIdentityGsm;->getMcc()I

    move-result v3

    invoke-virtual {v0}, Landroid/telephony/CellIdentityGsm;->getMnc()I

    move-result v4

    invoke-virtual {v0}, Landroid/telephony/CellIdentityGsm;->getLac()I

    move-result v5

    .line 796
    invoke-virtual {v0}, Landroid/telephony/CellIdentityGsm;->getCid()I

    move-result v6

    .line 797
    invoke-virtual {p0}, Landroid/telephony/CellInfoGsm;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthGsm;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/CellSignalStrengthGsm;->getDbm()I

    move-result v7

    move v2, p1

    .line 795
    invoke-static/range {v1 .. v7}, Lcom/autonavi/aps/amapapi/restruct/e;->a(IZIIIII)Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object p1

    .line 799
    invoke-virtual {p0}, Landroid/telephony/CellInfoGsm;->getCellIdentity()Landroid/telephony/CellIdentityGsm;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/CellIdentityGsm;->getBsic()I

    move-result v0

    iput v0, p1, Lcom/autonavi/aps/amapapi/restruct/d;->o:I

    .line 800
    invoke-virtual {p0}, Landroid/telephony/CellInfoGsm;->getCellIdentity()Landroid/telephony/CellIdentityGsm;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/CellIdentityGsm;->getArfcn()I

    move-result v0

    iput v0, p1, Lcom/autonavi/aps/amapapi/restruct/d;->p:I

    .line 801
    invoke-virtual {p0}, Landroid/telephony/CellInfoGsm;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthGsm;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/CellSignalStrengthGsm;->getTimingAdvance()I

    move-result v0

    iput v0, p1, Lcom/autonavi/aps/amapapi/restruct/d;->q:I

    .line 802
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

    .line 834
    invoke-virtual {p0}, Landroid/telephony/CellInfoLte;->getCellIdentity()Landroid/telephony/CellIdentityLte;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 837
    :cond_0
    invoke-virtual {p0}, Landroid/telephony/CellInfoLte;->getCellIdentity()Landroid/telephony/CellIdentityLte;

    move-result-object v0

    const/4 v1, 0x3

    .line 838
    invoke-virtual {v0}, Landroid/telephony/CellIdentityLte;->getMcc()I

    move-result v3

    invoke-virtual {v0}, Landroid/telephony/CellIdentityLte;->getMnc()I

    move-result v4

    .line 839
    invoke-virtual {v0}, Landroid/telephony/CellIdentityLte;->getTac()I

    move-result v5

    .line 840
    invoke-virtual {v0}, Landroid/telephony/CellIdentityLte;->getCi()I

    move-result v6

    .line 841
    invoke-virtual {p0}, Landroid/telephony/CellInfoLte;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthLte;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/CellSignalStrengthLte;->getDbm()I

    move-result v7

    move v2, p1

    .line 838
    invoke-static/range {v1 .. v7}, Lcom/autonavi/aps/amapapi/restruct/e;->a(IZIIIII)Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object p1

    .line 846
    invoke-virtual {v0}, Landroid/telephony/CellIdentityLte;->getPci()I

    move-result v1

    iput v1, p1, Lcom/autonavi/aps/amapapi/restruct/d;->o:I

    .line 849
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    if-lt v1, v2, :cond_1

    .line 850
    invoke-virtual {v0}, Landroid/telephony/CellIdentityLte;->getEarfcn()I

    move-result v0

    iput v0, p1, Lcom/autonavi/aps/amapapi/restruct/d;->p:I

    .line 852
    :cond_1
    invoke-virtual {p0}, Landroid/telephony/CellInfoLte;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthLte;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/CellSignalStrengthLte;->getTimingAdvance()I

    move-result v0

    iput v0, p1, Lcom/autonavi/aps/amapapi/restruct/d;->q:I

    .line 853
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

    .line 865
    invoke-virtual {p0}, Landroid/telephony/CellInfoNr;->getCellIdentity()Landroid/telephony/CellIdentity;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 868
    :cond_0
    invoke-virtual {p0}, Landroid/telephony/CellInfoNr;->getCellIdentity()Landroid/telephony/CellIdentity;

    move-result-object v0

    check-cast v0, Landroid/telephony/CellIdentityNr;

    .line 869
    invoke-virtual {v0}, Landroid/telephony/CellIdentityNr;->getTac()I

    move-result v1

    const v2, 0x7fffffff

    const/4 v3, 0x0

    if-ne v1, v2, :cond_1

    .line 870
    sget-object v2, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    const-string v4, "HUAWEI"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "getHwTac"

    :try_start_0
    new-array v4, v3, [Ljava/lang/Object;

    .line 873
    invoke-static {v0, v2, v4}, Lcom/autonavi/aps/amapapi/utils/e;->b(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    .line 875
    invoke-virtual {v2}, Ljava/lang/Throwable;->printStackTrace()V

    .line 878
    :cond_1
    :goto_0
    invoke-virtual {v0}, Landroid/telephony/CellIdentityNr;->getNci()J

    move-result-wide v4

    .line 882
    :try_start_1
    invoke-virtual {v0}, Landroid/telephony/CellIdentityNr;->getMccString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 883
    :try_start_2
    invoke-virtual {v0}, Landroid/telephony/CellIdentityNr;->getMncString()Ljava/lang/String;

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

    .line 885
    :goto_1
    invoke-virtual {v6}, Ljava/lang/Throwable;->printStackTrace()V

    move v9, v2

    const/4 v10, 0x0

    .line 888
    :goto_2
    invoke-virtual {p0}, Landroid/telephony/CellInfoNr;->getCellSignalStrength()Landroid/telephony/CellSignalStrength;

    move-result-object v2

    check-cast v2, Landroid/telephony/CellSignalStrengthNr;

    .line 889
    invoke-virtual {v2}, Landroid/telephony/CellSignalStrengthNr;->getSsRsrp()I

    move-result v13

    const/4 v7, 0x5

    .line 891
    invoke-virtual {v0}, Landroid/telephony/CellIdentityNr;->getTac()I

    move-result v11

    const/4 v12, 0x0

    move v8, p1

    .line 890
    invoke-static/range {v7 .. v13}, Lcom/autonavi/aps/amapapi/restruct/e;->a(IZIIIII)Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object p1

    .line 894
    iput-wide v4, p1, Lcom/autonavi/aps/amapapi/restruct/d;->e:J

    const v2, 0xffffff

    const v3, 0xffff

    if-le v1, v2, :cond_2

    .line 896
    iput v3, p1, Lcom/autonavi/aps/amapapi/restruct/d;->c:I

    goto :goto_3

    :cond_2
    if-le v1, v3, :cond_3

    .line 899
    iput v3, p1, Lcom/autonavi/aps/amapapi/restruct/d;->c:I

    .line 901
    iput v1, p1, Lcom/autonavi/aps/amapapi/restruct/d;->q:I

    goto :goto_3

    .line 903
    :cond_3
    iput v1, p1, Lcom/autonavi/aps/amapapi/restruct/d;->c:I

    .line 906
    :goto_3
    invoke-virtual {v0}, Landroid/telephony/CellIdentityNr;->getPci()I

    move-result v1

    iput v1, p1, Lcom/autonavi/aps/amapapi/restruct/d;->o:I

    .line 907
    invoke-virtual {v0}, Landroid/telephony/CellIdentityNr;->getNrarfcn()I

    move-result v0

    iput v0, p1, Lcom/autonavi/aps/amapapi/restruct/d;->p:I

    .line 908
    invoke-virtual {p0}, Landroid/telephony/CellInfoNr;->getCellSignalStrength()Landroid/telephony/CellSignalStrength;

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

    .line 813
    invoke-virtual {p0}, Landroid/telephony/CellInfoWcdma;->getCellIdentity()Landroid/telephony/CellIdentityWcdma;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 816
    :cond_0
    invoke-virtual {p0}, Landroid/telephony/CellInfoWcdma;->getCellIdentity()Landroid/telephony/CellIdentityWcdma;

    move-result-object v0

    const/4 v1, 0x4

    .line 817
    invoke-virtual {v0}, Landroid/telephony/CellIdentityWcdma;->getMcc()I

    move-result v3

    invoke-virtual {v0}, Landroid/telephony/CellIdentityWcdma;->getMnc()I

    move-result v4

    .line 818
    invoke-virtual {v0}, Landroid/telephony/CellIdentityWcdma;->getLac()I

    move-result v5

    .line 819
    invoke-virtual {v0}, Landroid/telephony/CellIdentityWcdma;->getCid()I

    move-result v6

    invoke-virtual {p0}, Landroid/telephony/CellInfoWcdma;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthWcdma;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/CellSignalStrengthWcdma;->getDbm()I

    move-result v7

    move v2, p1

    .line 817
    invoke-static/range {v1 .. v7}, Lcom/autonavi/aps/amapapi/restruct/e;->a(IZIIIII)Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object p1

    .line 820
    invoke-virtual {v0}, Landroid/telephony/CellIdentityWcdma;->getPsc()I

    move-result v0

    iput v0, p1, Lcom/autonavi/aps/amapapi/restruct/d;->o:I

    .line 822
    invoke-virtual {p0}, Landroid/telephony/CellInfoWcdma;->getCellIdentity()Landroid/telephony/CellIdentityWcdma;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/CellIdentityWcdma;->getUarfcn()I

    move-result v0

    iput v0, p1, Lcom/autonavi/aps/amapapi/restruct/d;->p:I

    .line 823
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

    .line 609
    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/i;->a(Landroid/telephony/TelephonyManager;)[Ljava/lang/String;

    move-result-object v0

    .line 610
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->a:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 611
    instance-of v1, p1, Landroid/telephony/gsm/GsmCellLocation;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    .line 615
    check-cast p1, Landroid/telephony/gsm/GsmCellLocation;

    .line 616
    new-instance v1, Lcom/autonavi/aps/amapapi/restruct/d;

    invoke-direct {v1, v3, v3}, Lcom/autonavi/aps/amapapi/restruct/d;-><init>(IZ)V

    .line 617
    aget-object v4, v0, v2

    invoke-static {v4}, Lcom/autonavi/aps/amapapi/utils/i;->e(Ljava/lang/String;)I

    move-result v4

    iput v4, v1, Lcom/autonavi/aps/amapapi/restruct/d;->a:I

    .line 618
    aget-object v0, v0, v3

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/i;->e(Ljava/lang/String;)I

    move-result v0

    iput v0, v1, Lcom/autonavi/aps/amapapi/restruct/d;->b:I

    .line 619
    invoke-virtual {p1}, Landroid/telephony/gsm/GsmCellLocation;->getLac()I

    move-result v0

    iput v0, v1, Lcom/autonavi/aps/amapapi/restruct/d;->c:I

    .line 620
    invoke-virtual {p1}, Landroid/telephony/gsm/GsmCellLocation;->getCid()I

    move-result p1

    iput p1, v1, Lcom/autonavi/aps/amapapi/restruct/d;->d:I

    .line 621
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->d:Landroid/telephony/SignalStrength;

    if-eqz p1, :cond_1

    .line 622
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->d:Landroid/telephony/SignalStrength;

    invoke-virtual {p1}, Landroid/telephony/SignalStrength;->getGsmSignalStrength()I

    move-result p1

    const/16 v0, 0x63

    if-ne p1, v0, :cond_0

    const p1, 0x7fffffff

    goto :goto_0

    .line 624
    :cond_0
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/restruct/e;->b(I)I

    move-result p1

    :goto_0
    iput p1, v1, Lcom/autonavi/aps/amapapi/restruct/d;->s:I

    .line 626
    :cond_1
    iput-boolean v2, v1, Lcom/autonavi/aps/amapapi/restruct/d;->r:Z

    .line 627
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->m:Lcom/autonavi/aps/amapapi/restruct/c;

    invoke-virtual {p1, v1}, Lcom/autonavi/aps/amapapi/restruct/c;->a(Ljava/lang/Object;)V

    .line 628
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->a:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 629
    monitor-exit p0

    return-void

    :cond_2
    :try_start_1
    instance-of v1, p1, Landroid/telephony/cdma/CdmaCellLocation;

    if-eqz v1, :cond_4

    .line 633
    check-cast p1, Landroid/telephony/cdma/CdmaCellLocation;

    .line 634
    new-instance v1, Lcom/autonavi/aps/amapapi/restruct/d;

    const/4 v4, 0x2

    invoke-direct {v1, v4, v3}, Lcom/autonavi/aps/amapapi/restruct/d;-><init>(IZ)V

    .line 635
    aget-object v4, v0, v2

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    iput v4, v1, Lcom/autonavi/aps/amapapi/restruct/d;->a:I

    .line 636
    aget-object v0, v0, v3

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, v1, Lcom/autonavi/aps/amapapi/restruct/d;->b:I

    .line 637
    invoke-virtual {p1}, Landroid/telephony/cdma/CdmaCellLocation;->getBaseStationLatitude()I

    move-result v0

    iput v0, v1, Lcom/autonavi/aps/amapapi/restruct/d;->f:I

    .line 638
    invoke-virtual {p1}, Landroid/telephony/cdma/CdmaCellLocation;->getBaseStationLongitude()I

    move-result v0

    iput v0, v1, Lcom/autonavi/aps/amapapi/restruct/d;->g:I

    .line 639
    invoke-virtual {p1}, Landroid/telephony/cdma/CdmaCellLocation;->getSystemId()I

    move-result v0

    iput v0, v1, Lcom/autonavi/aps/amapapi/restruct/d;->h:I

    .line 640
    invoke-virtual {p1}, Landroid/telephony/cdma/CdmaCellLocation;->getNetworkId()I

    move-result v0

    iput v0, v1, Lcom/autonavi/aps/amapapi/restruct/d;->i:I

    .line 641
    invoke-virtual {p1}, Landroid/telephony/cdma/CdmaCellLocation;->getBaseStationId()I

    move-result p1

    iput p1, v1, Lcom/autonavi/aps/amapapi/restruct/d;->j:I

    .line 642
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->d:Landroid/telephony/SignalStrength;

    if-eqz p1, :cond_3

    .line 643
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->d:Landroid/telephony/SignalStrength;

    invoke-virtual {p1}, Landroid/telephony/SignalStrength;->getCdmaDbm()I

    move-result p1

    iput p1, v1, Lcom/autonavi/aps/amapapi/restruct/d;->s:I

    .line 645
    :cond_3
    iput-boolean v2, v1, Lcom/autonavi/aps/amapapi/restruct/d;->r:Z

    .line 646
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->m:Lcom/autonavi/aps/amapapi/restruct/c;

    invoke-virtual {p1, v1}, Lcom/autonavi/aps/amapapi/restruct/c;->a(Ljava/lang/Object;)V

    .line 647
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->a:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 649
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

.method private static b(I)I
    .locals 0

    mul-int/lit8 p0, p0, 0x2

    add-int/lit8 p0, p0, -0x71

    return p0
.end method

.method private b(ZZ)V
    .locals 4

    .line 557
    iget-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->e:Z

    const/4 v1, 0x0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    if-eqz v0, :cond_2

    .line 564
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v0, v2, :cond_2

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->h:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    if-lt v0, v2, :cond_2

    .line 565
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->q:Landroid/telephony/TelephonyManager$CellInfoCallback;

    if-nez v0, :cond_0

    .line 566
    new-instance v0, Lcom/autonavi/aps/amapapi/restruct/e$a;

    invoke-direct {v0, p0}, Lcom/autonavi/aps/amapapi/restruct/e$a;-><init>(Lcom/autonavi/aps/amapapi/restruct/e;)V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->q:Landroid/telephony/TelephonyManager$CellInfoCallback;

    .line 568
    :cond_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    invoke-static {}, Lcom/amap/api/col/3l/jd;->a()Lcom/amap/api/col/3l/jd;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/col/3l/jd;->d()Ljava/util/concurrent/Executor;

    move-result-object v2

    iget-object v3, p0, Lcom/autonavi/aps/amapapi/restruct/e;->q:Landroid/telephony/TelephonyManager$CellInfoCallback;

    invoke-virtual {v0, v2, v3}, Landroid/telephony/TelephonyManager;->requestCellInfoUpdate(Ljava/util/concurrent/Executor;Landroid/telephony/TelephonyManager$CellInfoCallback;)V

    if-nez p2, :cond_1

    if-eqz p1, :cond_2

    :cond_1
    const/4 p1, 0x0

    .line 572
    :goto_0
    iget-boolean p2, p0, Lcom/autonavi/aps/amapapi/restruct/e;->r:Z

    if-nez p2, :cond_2

    const/16 p2, 0x14

    if-ge p1, p2, :cond_2

    const-wide/16 v2, 0x5

    .line 574
    :try_start_0
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 583
    :cond_2
    iput-boolean v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->j:Z

    .line 584
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    if-eqz p1, :cond_3

    .line 585
    invoke-virtual {p1}, Landroid/telephony/TelephonyManager;->getNetworkOperator()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->k:Ljava/lang/String;

    .line 586
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_3

    const/4 p1, 0x1

    .line 587
    iput-boolean p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->j:Z

    .line 590
    :cond_3
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->n:J

    return-void
.end method

.method static synthetic b(Lcom/autonavi/aps/amapapi/restruct/e;)Z
    .locals 1

    const/4 v0, 0x1

    .line 55
    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->r:Z

    return v0
.end method

.method static synthetic c(Lcom/autonavi/aps/amapapi/restruct/e;)Landroid/telephony/CellLocation;
    .locals 0

    .line 55
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/e;->t()Landroid/telephony/CellLocation;

    move-result-object p0

    return-object p0
.end method

.method static synthetic d(Lcom/autonavi/aps/amapapi/restruct/e;)Ljava/util/List;
    .locals 0

    .line 55
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/e;->u()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic e(Lcom/autonavi/aps/amapapi/restruct/e;)Lcom/autonavi/aps/amapapi/c;
    .locals 0

    .line 55
    iget-object p0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->u:Lcom/autonavi/aps/amapapi/c;

    return-object p0
.end method

.method private o()V
    .locals 1

    .line 258
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    if-nez v0, :cond_0

    return-void

    .line 261
    :cond_0
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/e;->p()V

    return-void
.end method

.method private p()V
    .locals 8

    .line 304
    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->c:Landroid/telephony/PhoneStateListener;

    if-nez v0, :cond_0

    .line 305
    new-instance v0, Lcom/autonavi/aps/amapapi/restruct/e$b;

    invoke-direct {v0, p0}, Lcom/autonavi/aps/amapapi/restruct/e$b;-><init>(Lcom/autonavi/aps/amapapi/restruct/e;)V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->c:Landroid/telephony/PhoneStateListener;

    :cond_0
    const/16 v0, 0x140

    .line 310
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v2, "hasFineLocPerm"

    const-string v3, "hasNoFineLocPerm"

    const-string v4, "android.permission.ACCESS_FINE_LOCATION"

    const/16 v5, 0x150

    const/16 v6, 0x1f

    if-lt v1, v6, :cond_2

    .line 311
    :try_start_1
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->h:Landroid/content/Context;

    invoke-virtual {v1, v4}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_1

    .line 313
    iput-object v2, p0, Lcom/autonavi/aps/amapapi/restruct/e;->t:Ljava/lang/String;

    goto :goto_0

    .line 316
    :cond_1
    iput-object v3, p0, Lcom/autonavi/aps/amapapi/restruct/e;->t:Ljava/lang/String;

    goto :goto_1

    :cond_2
    :goto_0
    const/16 v0, 0x150

    .line 324
    :goto_1
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x11

    if-lt v1, v5, :cond_9

    .line 325
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v1, v6, :cond_8

    .line 326
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->h:Landroid/content/Context;

    const-string v5, "android.permission.READ_PHONE_STATE"

    invoke-virtual {v1, v5}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-nez v1, :cond_3

    const/4 v1, 0x1

    goto :goto_2

    :cond_3
    const/4 v1, 0x0

    .line 327
    :goto_2
    iget-object v7, p0, Lcom/autonavi/aps/amapapi/restruct/e;->h:Landroid/content/Context;

    invoke-virtual {v7, v4}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v4

    if-nez v4, :cond_4

    goto :goto_3

    :cond_4
    const/4 v5, 0x0

    :goto_3
    if-eqz v1, :cond_5

    if-eqz v5, :cond_5

    or-int/lit16 v0, v0, 0x400

    :cond_5
    if-eqz v1, :cond_6

    const-string v1, "hasReadPhoneStatePerm"

    goto :goto_4

    :cond_6
    const-string v1, "hasNoReadPhoneStatePerm"

    .line 334
    :goto_4
    iput-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->s:Ljava/lang/String;

    if-eqz v5, :cond_7

    goto :goto_5

    :cond_7
    move-object v2, v3

    .line 335
    :goto_5
    iput-object v2, p0, Lcom/autonavi/aps/amapapi/restruct/e;->t:Ljava/lang/String;

    .line 336
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "CgiManager | mLFLPerm = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/restruct/e;->t:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ";mLRPSPerm = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/restruct/e;->s:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_6

    :cond_8
    or-int/lit16 v0, v0, 0x400

    .line 342
    :cond_9
    :goto_6
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->c:Landroid/telephony/PhoneStateListener;

    if-eqz v1, :cond_a

    .line 343
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/restruct/e;->c:Landroid/telephony/PhoneStateListener;

    invoke-virtual {v1, v2, v0}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :cond_a
    return-void

    :catch_0
    move-exception v0

    .line 346
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method private q()I
    .locals 1

    .line 445
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/restruct/e;->e()Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 448
    iget v0, v0, Lcom/autonavi/aps/amapapi/restruct/d;->l:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private r()Landroid/telephony/CellLocation;
    .locals 4

    .line 467
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 470
    :try_start_0
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getCellLocation()Landroid/telephony/CellLocation;

    move-result-object v0

    .line 471
    iput-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->g:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    .line 476
    iput-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->g:Ljava/lang/String;

    const-string v2, "CgiManager"

    const-string v3, "getCellLocation"

    .line 477
    invoke-static {v0, v2, v3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :catch_0
    move-exception v0

    .line 474
    invoke-virtual {v0}, Ljava/lang/SecurityException;->getMessage()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->g:Ljava/lang/String;

    :cond_0
    :goto_0
    return-object v1
.end method

.method private s()Z
    .locals 6

    .line 498
    iget-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->e:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 500
    :cond_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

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

.method private t()Landroid/telephony/CellLocation;
    .locals 1

    .line 598
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 601
    :cond_0
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/e;->r()Landroid/telephony/CellLocation;

    move-result-object v0

    return-object v0
.end method

.method private u()Ljava/util/List;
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

    .line 662
    :try_start_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->c()I

    move-result v1

    const/16 v2, 0x12

    if-ge v1, v2, :cond_0

    return-object v0

    .line 665
    :cond_0
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_1

    return-object v0

    .line 670
    :cond_1
    :try_start_1
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getAllCellInfo()Ljava/util/List;

    move-result-object v1
    :try_end_1
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 671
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

    .line 673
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

    .line 681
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
            "Lcom/amap/api/col/3l/kl;",
            ">;"
        }
    .end annotation

    .line 126
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 127
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getAllCellInfo()Ljava/util/List;

    move-result-object v1

    .line 139
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x11

    if-lt v2, v3, :cond_7

    if-eqz v1, :cond_7

    .line 141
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

    .line 142
    instance-of v3, v2, Landroid/telephony/CellInfoCdma;

    const/4 v4, 0x1

    if-eqz v3, :cond_1

    .line 143
    move-object v3, v2

    check-cast v3, Landroid/telephony/CellInfoCdma;

    .line 144
    invoke-virtual {v3}, Landroid/telephony/CellInfoCdma;->getCellIdentity()Landroid/telephony/CellIdentityCdma;

    move-result-object v5

    .line 145
    new-instance v6, Lcom/amap/api/col/3l/km;

    invoke-virtual {v2}, Landroid/telephony/CellInfo;->isRegistered()Z

    move-result v2

    invoke-direct {v6, v2, v4}, Lcom/amap/api/col/3l/km;-><init>(ZZ)V

    .line 146
    invoke-virtual {v5}, Landroid/telephony/CellIdentityCdma;->getLatitude()I

    move-result v2

    iput v2, v6, Lcom/amap/api/col/3l/km;->m:I

    .line 147
    invoke-virtual {v5}, Landroid/telephony/CellIdentityCdma;->getLongitude()I

    move-result v2

    iput v2, v6, Lcom/amap/api/col/3l/km;->n:I

    .line 148
    invoke-virtual {v5}, Landroid/telephony/CellIdentityCdma;->getSystemId()I

    move-result v2

    iput v2, v6, Lcom/amap/api/col/3l/km;->j:I

    .line 149
    invoke-virtual {v5}, Landroid/telephony/CellIdentityCdma;->getNetworkId()I

    move-result v2

    iput v2, v6, Lcom/amap/api/col/3l/km;->k:I

    .line 150
    invoke-virtual {v5}, Landroid/telephony/CellIdentityCdma;->getBasestationId()I

    move-result v2

    iput v2, v6, Lcom/amap/api/col/3l/km;->l:I

    .line 151
    invoke-virtual {v3}, Landroid/telephony/CellInfoCdma;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthCdma;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/CellSignalStrengthCdma;->getAsuLevel()I

    move-result v2

    iput v2, v6, Lcom/amap/api/col/3l/km;->d:I

    .line 152
    invoke-virtual {v3}, Landroid/telephony/CellInfoCdma;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthCdma;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/CellSignalStrengthCdma;->getCdmaDbm()I

    move-result v2

    iput v2, v6, Lcom/amap/api/col/3l/km;->c:I

    .line 154
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 155
    :cond_1
    instance-of v3, v2, Landroid/telephony/CellInfoGsm;

    const/16 v5, 0x18

    if-eqz v3, :cond_3

    .line 156
    move-object v3, v2

    check-cast v3, Landroid/telephony/CellInfoGsm;

    .line 157
    invoke-virtual {v3}, Landroid/telephony/CellInfoGsm;->getCellIdentity()Landroid/telephony/CellIdentityGsm;

    move-result-object v6

    .line 158
    new-instance v7, Lcom/amap/api/col/3l/kn;

    invoke-virtual {v2}, Landroid/telephony/CellInfo;->isRegistered()Z

    move-result v2

    invoke-direct {v7, v2, v4}, Lcom/amap/api/col/3l/kn;-><init>(ZZ)V

    .line 159
    invoke-virtual {v6}, Landroid/telephony/CellIdentityGsm;->getMcc()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v7, Lcom/amap/api/col/3l/kn;->a:Ljava/lang/String;

    .line 160
    invoke-virtual {v6}, Landroid/telephony/CellIdentityGsm;->getMnc()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v7, Lcom/amap/api/col/3l/kn;->b:Ljava/lang/String;

    .line 161
    invoke-virtual {v6}, Landroid/telephony/CellIdentityGsm;->getLac()I

    move-result v2

    iput v2, v7, Lcom/amap/api/col/3l/kn;->j:I

    .line 162
    invoke-virtual {v6}, Landroid/telephony/CellIdentityGsm;->getCid()I

    move-result v2

    iput v2, v7, Lcom/amap/api/col/3l/kn;->k:I

    .line 163
    invoke-virtual {v3}, Landroid/telephony/CellInfoGsm;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthGsm;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/CellSignalStrengthGsm;->getDbm()I

    move-result v2

    iput v2, v7, Lcom/amap/api/col/3l/kn;->c:I

    .line 164
    invoke-virtual {v3}, Landroid/telephony/CellInfoGsm;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthGsm;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/CellSignalStrengthGsm;->getAsuLevel()I

    move-result v2

    iput v2, v7, Lcom/amap/api/col/3l/kn;->d:I

    .line 167
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v2, v5, :cond_2

    .line 168
    invoke-virtual {v6}, Landroid/telephony/CellIdentityGsm;->getArfcn()I

    move-result v2

    iput v2, v7, Lcom/amap/api/col/3l/kn;->m:I

    .line 169
    invoke-virtual {v6}, Landroid/telephony/CellIdentityGsm;->getBsic()I

    move-result v2

    iput v2, v7, Lcom/amap/api/col/3l/kn;->n:I

    .line 171
    :cond_2
    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 172
    :cond_3
    instance-of v3, v2, Landroid/telephony/CellInfoLte;

    if-eqz v3, :cond_5

    .line 173
    move-object v3, v2

    check-cast v3, Landroid/telephony/CellInfoLte;

    .line 174
    invoke-virtual {v3}, Landroid/telephony/CellInfoLte;->getCellIdentity()Landroid/telephony/CellIdentityLte;

    move-result-object v4

    .line 175
    new-instance v6, Lcom/amap/api/col/3l/ko;

    invoke-virtual {v2}, Landroid/telephony/CellInfo;->isRegistered()Z

    move-result v2

    invoke-direct {v6, v2}, Lcom/amap/api/col/3l/ko;-><init>(Z)V

    .line 176
    invoke-virtual {v4}, Landroid/telephony/CellIdentityLte;->getMcc()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v6, Lcom/amap/api/col/3l/ko;->a:Ljava/lang/String;

    .line 177
    invoke-virtual {v4}, Landroid/telephony/CellIdentityLte;->getMnc()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v6, Lcom/amap/api/col/3l/ko;->b:Ljava/lang/String;

    .line 178
    invoke-virtual {v4}, Landroid/telephony/CellIdentityLte;->getPci()I

    move-result v2

    iput v2, v6, Lcom/amap/api/col/3l/ko;->l:I

    .line 179
    invoke-virtual {v3}, Landroid/telephony/CellInfoLte;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthLte;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/CellSignalStrengthLte;->getAsuLevel()I

    move-result v2

    iput v2, v6, Lcom/amap/api/col/3l/ko;->d:I

    .line 180
    invoke-virtual {v4}, Landroid/telephony/CellIdentityLte;->getCi()I

    move-result v2

    iput v2, v6, Lcom/amap/api/col/3l/ko;->k:I

    .line 181
    invoke-virtual {v4}, Landroid/telephony/CellIdentityLte;->getTac()I

    move-result v2

    iput v2, v6, Lcom/amap/api/col/3l/ko;->j:I

    .line 182
    invoke-virtual {v3}, Landroid/telephony/CellInfoLte;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthLte;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/CellSignalStrengthLte;->getTimingAdvance()I

    move-result v2

    iput v2, v6, Lcom/amap/api/col/3l/ko;->n:I

    .line 183
    invoke-virtual {v3}, Landroid/telephony/CellInfoLte;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthLte;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/CellSignalStrengthLte;->getDbm()I

    move-result v2

    iput v2, v6, Lcom/amap/api/col/3l/ko;->c:I

    .line 187
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v2, v5, :cond_4

    .line 188
    invoke-virtual {v4}, Landroid/telephony/CellIdentityLte;->getEarfcn()I

    move-result v2

    iput v2, v6, Lcom/amap/api/col/3l/ko;->m:I

    .line 190
    :cond_4
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 192
    :cond_5
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x12

    if-lt v3, v6, :cond_0

    .line 194
    instance-of v3, v2, Landroid/telephony/CellInfoWcdma;

    if-eqz v3, :cond_0

    .line 195
    move-object v3, v2

    check-cast v3, Landroid/telephony/CellInfoWcdma;

    .line 196
    invoke-virtual {v3}, Landroid/telephony/CellInfoWcdma;->getCellIdentity()Landroid/telephony/CellIdentityWcdma;

    move-result-object v6

    .line 198
    new-instance v7, Lcom/amap/api/col/3l/kp;

    invoke-virtual {v2}, Landroid/telephony/CellInfo;->isRegistered()Z

    move-result v2

    invoke-direct {v7, v2, v4}, Lcom/amap/api/col/3l/kp;-><init>(ZZ)V

    .line 199
    invoke-virtual {v6}, Landroid/telephony/CellIdentityWcdma;->getMcc()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v7, Lcom/amap/api/col/3l/kp;->a:Ljava/lang/String;

    .line 200
    invoke-virtual {v6}, Landroid/telephony/CellIdentityWcdma;->getMnc()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v7, Lcom/amap/api/col/3l/kp;->b:Ljava/lang/String;

    .line 201
    invoke-virtual {v6}, Landroid/telephony/CellIdentityWcdma;->getLac()I

    move-result v2

    iput v2, v7, Lcom/amap/api/col/3l/kp;->j:I

    .line 202
    invoke-virtual {v6}, Landroid/telephony/CellIdentityWcdma;->getCid()I

    move-result v2

    iput v2, v7, Lcom/amap/api/col/3l/kp;->k:I

    .line 203
    invoke-virtual {v6}, Landroid/telephony/CellIdentityWcdma;->getPsc()I

    move-result v2

    iput v2, v7, Lcom/amap/api/col/3l/kp;->l:I

    .line 204
    invoke-virtual {v3}, Landroid/telephony/CellInfoWcdma;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthWcdma;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/CellSignalStrengthWcdma;->getAsuLevel()I

    move-result v2

    iput v2, v7, Lcom/amap/api/col/3l/kp;->d:I

    .line 205
    invoke-virtual {v3}, Landroid/telephony/CellInfoWcdma;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthWcdma;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/CellSignalStrengthWcdma;->getDbm()I

    move-result v2

    iput v2, v7, Lcom/amap/api/col/3l/kp;->c:I

    .line 207
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v2, v5, :cond_6

    .line 208
    invoke-virtual {v6}, Landroid/telephony/CellIdentityWcdma;->getUarfcn()I

    move-result v2

    iput v2, v7, Lcom/amap/api/col/3l/kp;->m:I

    .line 210
    :cond_6
    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_7
    return-object v0
.end method

.method public final a(Lcom/autonavi/aps/amapapi/c;)V
    .locals 0

    .line 1063
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->u:Lcom/autonavi/aps/amapapi/c;

    return-void
.end method

.method final declared-synchronized a(Ljava/util/List;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/telephony/CellInfo;",
            ">;)V"
        }
    .end annotation

    monitor-enter p0

    .line 691
    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->l:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    .line 692
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->l:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :cond_0
    if-eqz p1, :cond_a

    .line 694
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-gtz v0, :cond_1

    goto/16 :goto_2

    :cond_1
    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 697
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_8

    .line 698
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/CellInfo;

    if-eqz v2, :cond_7

    const/4 v4, 0x0

    .line 703
    invoke-virtual {v2}, Landroid/telephony/CellInfo;->isRegistered()Z

    move-result v5

    .line 704
    instance-of v6, v2, Landroid/telephony/CellInfoCdma;

    if-eqz v6, :cond_2

    .line 705
    check-cast v2, Landroid/telephony/CellInfoCdma;

    .line 706
    invoke-direct {p0, v2, v5}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Landroid/telephony/CellInfoCdma;Z)Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object v4

    goto :goto_1

    .line 707
    :cond_2
    instance-of v6, v2, Landroid/telephony/CellInfoGsm;

    if-eqz v6, :cond_3

    .line 708
    check-cast v2, Landroid/telephony/CellInfoGsm;

    .line 709
    invoke-static {v2, v5}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Landroid/telephony/CellInfoGsm;Z)Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object v4

    goto :goto_1

    .line 710
    :cond_3
    instance-of v6, v2, Landroid/telephony/CellInfoWcdma;

    if-eqz v6, :cond_4

    .line 711
    check-cast v2, Landroid/telephony/CellInfoWcdma;

    .line 712
    invoke-static {v2, v5}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Landroid/telephony/CellInfoWcdma;Z)Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object v4

    goto :goto_1

    .line 713
    :cond_4
    instance-of v6, v2, Landroid/telephony/CellInfoLte;

    if-eqz v6, :cond_5

    .line 714
    check-cast v2, Landroid/telephony/CellInfoLte;

    .line 715
    invoke-static {v2, v5}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Landroid/telephony/CellInfoLte;Z)Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object v4

    goto :goto_1

    .line 716
    :cond_5
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x1d

    if-lt v6, v7, :cond_6

    instance-of v6, v2, Landroid/telephony/CellInfoNr;

    if-eqz v6, :cond_6

    .line 717
    check-cast v2, Landroid/telephony/CellInfoNr;

    .line 718
    invoke-static {v2, v5}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Landroid/telephony/CellInfoNr;Z)Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object v4

    :cond_6
    :goto_1
    if-eqz v4, :cond_7

    .line 721
    iget-object v2, p0, Lcom/autonavi/aps/amapapi/restruct/e;->m:Lcom/autonavi/aps/amapapi/restruct/c;

    invoke-virtual {v2, v4}, Lcom/autonavi/aps/amapapi/restruct/c;->a(Ljava/lang/Object;)V

    const-wide/32 v5, 0xffff

    .line 722
    iget-object v2, p0, Lcom/autonavi/aps/amapapi/restruct/e;->m:Lcom/autonavi/aps/amapapi/restruct/c;

    invoke-virtual {v2, v4}, Lcom/autonavi/aps/amapapi/restruct/c;->e(Ljava/lang/Object;)J

    move-result-wide v7

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    long-to-int v2, v5

    int-to-short v2, v2

    iput-short v2, v4, Lcom/autonavi/aps/amapapi/restruct/d;->m:S

    .line 723
    iput-boolean v3, v4, Lcom/autonavi/aps/amapapi/restruct/d;->r:Z

    .line 724
    iget-object v2, p0, Lcom/autonavi/aps/amapapi/restruct/e;->l:Ljava/util/ArrayList;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 727
    :cond_8
    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->i:Z

    .line 728
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->l:Ljava/util/ArrayList;

    if-eqz p1, :cond_9

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->l:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lez p1, :cond_9

    .line 729
    iput-boolean v3, p0, Lcom/autonavi/aps/amapapi/restruct/e;->i:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 731
    :cond_9
    monitor-exit p0

    return-void

    .line 695
    :cond_a
    :goto_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final a(Z)V
    .locals 2

    .line 507
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->m:Lcom/autonavi/aps/amapapi/restruct/c;

    invoke-virtual {v0, p1}, Lcom/autonavi/aps/amapapi/restruct/c;->a(Z)V

    const-wide/16 v0, 0x0

    .line 508
    iput-wide v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->n:J

    .line 509
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->p:Ljava/lang/Object;

    monitor-enter p1

    const/4 v0, 0x1

    .line 510
    :try_start_0
    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->o:Z

    .line 511
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 512
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->c:Landroid/telephony/PhoneStateListener;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 514
    :try_start_1
    invoke-virtual {p1, v0, v1}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    const-string v0, "CgiManager"

    const-string v1, "destroy"

    .line 517
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    const/4 p1, 0x0

    .line 520
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->c:Landroid/telephony/PhoneStateListener;

    .line 521
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->d:Landroid/telephony/SignalStrength;

    .line 522
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    return-void

    :catchall_1
    move-exception v0

    .line 511
    :try_start_2
    monitor-exit p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0
.end method

.method public final a(ZZ)V
    .locals 1

    .line 236
    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->h:Landroid/content/Context;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/i;->a(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->e:Z

    .line 237
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/e;->s()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 238
    invoke-direct {p0, p1, p2}, Lcom/autonavi/aps/amapapi/restruct/e;->b(ZZ)V

    .line 239
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/e;->t()Landroid/telephony/CellLocation;

    move-result-object p1

    .line 240
    invoke-direct {p0, p1}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Landroid/telephony/CellLocation;)V

    .line 241
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/e;->u()Ljava/util/List;

    move-result-object p1

    .line 242
    invoke-virtual {p0, p1}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Ljava/util/List;)V

    .line 244
    :cond_0
    iget-boolean p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->e:Z

    if-eqz p1, :cond_1

    .line 245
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

    .line 250
    invoke-static {p1, p2, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catch_0
    move-exception p1

    .line 248
    invoke-virtual {p1}, Ljava/lang/SecurityException;->getMessage()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->g:Ljava/lang/String;

    return-void
.end method

.method public final b()V
    .locals 5

    const/4 v0, 0x0

    .line 274
    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v1, v2, :cond_4

    .line 275
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->h:Landroid/content/Context;

    const-string v2, "android.permission.ACCESS_FINE_LOCATION"

    invoke-virtual {v1, v2}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "hasFineLocPerm"

    goto :goto_0

    :cond_0
    const-string v1, "hasNoFineLocPerm"

    .line 281
    :goto_0
    iget-object v2, p0, Lcom/autonavi/aps/amapapi/restruct/e;->h:Landroid/content/Context;

    const-string v3, "android.permission.READ_PHONE_STATE"

    invoke-virtual {v2, v3}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "hasReadPhoneStatePerm"

    goto :goto_1

    :cond_1
    const-string v2, "hasNoReadPhoneStatePerm"

    .line 286
    :goto_1
    iget-object v3, p0, Lcom/autonavi/aps/amapapi/restruct/e;->t:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_2

    iget-object v3, p0, Lcom/autonavi/aps/amapapi/restruct/e;->t:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const/4 v0, 0x1

    .line 289
    :cond_2
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->s:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->s:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_2

    :cond_3
    move v4, v0

    :goto_2
    if-eqz v4, :cond_4

    .line 294
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/e;->p()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_4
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

    .line 371
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 372
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->a:Ljava/util/ArrayList;

    if-eqz v1, :cond_0

    .line 373
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->a:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/autonavi/aps/amapapi/restruct/d;

    .line 374
    invoke-virtual {v2}, Lcom/autonavi/aps/amapapi/restruct/d;->d()Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 377
    :cond_0
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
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

    .line 385
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 386
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->l:Ljava/util/ArrayList;

    if-eqz v1, :cond_0

    .line 387
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->l:Ljava/util/ArrayList;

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

    throw v0
.end method

.method public final declared-synchronized e()Lcom/autonavi/aps/amapapi/restruct/d;
    .locals 3

    monitor-enter p0

    .line 399
    :try_start_0
    iget-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->e:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 400
    monitor-exit p0

    return-object v1

    .line 403
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->a:Ljava/util/ArrayList;

    .line 404
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_1

    const/4 v1, 0x0

    .line 405
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/autonavi/aps/amapapi/restruct/d;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/restruct/d;->d()Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    .line 407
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

    .line 415
    :try_start_0
    iget-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->e:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 416
    monitor-exit p0

    return-object v1

    .line 418
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->l:Ljava/util/ArrayList;

    .line 419
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_3

    .line 420
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/autonavi/aps/amapapi/restruct/d;

    .line 421
    iget-boolean v3, v2, Lcom/autonavi/aps/amapapi/restruct/d;->n:Z

    if-eqz v3, :cond_1

    .line 422
    invoke-virtual {v2}, Lcom/autonavi/aps/amapapi/restruct/d;->d()Lcom/autonavi/aps/amapapi/restruct/d;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v0

    :cond_2
    const/4 v1, 0x0

    .line 426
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

    .line 428
    :cond_3
    monitor-exit p0

    return-object v1

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final g()I
    .locals 3

    .line 437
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

    .line 459
    invoke-direct {p0}, Lcom/autonavi/aps/amapapi/restruct/e;->q()I

    move-result v0

    and-int/lit8 v0, v0, 0x3

    return v0
.end method

.method public final i()Landroid/telephony/TelephonyManager;
    .locals 1

    .line 489
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    return-object v0
.end method

.method final declared-synchronized j()V
    .locals 1

    monitor-enter p0

    const/4 v0, 0x0

    .line 742
    :try_start_0
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->g:Ljava/lang/String;

    .line 743
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 744
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->l:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v0, 0x0

    .line 745
    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->i:Z

    .line 746
    iput-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->j:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 747
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final k()Ljava/lang/String;
    .locals 1

    .line 757
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->g:Ljava/lang/String;

    return-object v0
.end method

.method public final l()Ljava/lang/String;
    .locals 1

    .line 780
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->k:Ljava/lang/String;

    return-object v0
.end method

.method public final declared-synchronized m()Ljava/lang/String;
    .locals 7

    monitor-enter p0

    .line 973
    :try_start_0
    iget-boolean v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->e:Z

    if-eqz v0, :cond_0

    .line 974
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/restruct/e;->j()V

    .line 976
    :cond_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 977
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    goto :goto_0

    .line 979
    :cond_1
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 981
    :goto_0
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/restruct/e;->h()I

    move-result v0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_2

    goto :goto_2

    :cond_2
    const/4 v0, 0x1

    .line 984
    :goto_1
    iget-object v3, p0, Lcom/autonavi/aps/amapapi/restruct/e;->a:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v0, v3, :cond_3

    .line 985
    iget-object v3, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    const-string v4, "#"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/autonavi/aps/amapapi/restruct/e;->a:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/autonavi/aps/amapapi/restruct/d;

    iget v4, v4, Lcom/autonavi/aps/amapapi/restruct/d;->b:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 986
    iget-object v3, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    const-string v4, "|"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/autonavi/aps/amapapi/restruct/e;->a:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/autonavi/aps/amapapi/restruct/d;

    iget v4, v4, Lcom/autonavi/aps/amapapi/restruct/d;->c:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 987
    iget-object v3, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    const-string v4, "|"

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

    .line 993
    :goto_3
    iget-object v3, p0, Lcom/autonavi/aps/amapapi/restruct/e;->l:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v0, v3, :cond_7

    .line 994
    iget-object v3, p0, Lcom/autonavi/aps/amapapi/restruct/e;->l:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/autonavi/aps/amapapi/restruct/d;

    .line 995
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

    .line 1002
    :cond_4
    iget v4, v3, Lcom/autonavi/aps/amapapi/restruct/d;->l:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_6

    .line 1003
    iget-object v4, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    const-string v5, "#"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v3, Lcom/autonavi/aps/amapapi/restruct/d;->l:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1004
    iget-object v4, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    const-string v5, "|"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v3, Lcom/autonavi/aps/amapapi/restruct/d;->a:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1005
    iget-object v4, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    const-string v5, "|"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v3, Lcom/autonavi/aps/amapapi/restruct/d;->h:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1006
    iget-object v4, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    const-string v5, "|"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v3, Lcom/autonavi/aps/amapapi/restruct/d;->i:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1007
    iget-object v4, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    const-string v5, "|"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v3, Lcom/autonavi/aps/amapapi/restruct/d;->j:I

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_5

    .line 997
    :cond_5
    :goto_4
    iget-object v4, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    const-string v5, "#"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v3, Lcom/autonavi/aps/amapapi/restruct/d;->l:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 998
    iget-object v4, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    const-string v5, "|"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v3, Lcom/autonavi/aps/amapapi/restruct/d;->a:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 999
    iget-object v4, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    const-string v5, "|"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v3, Lcom/autonavi/aps/amapapi/restruct/d;->b:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1000
    iget-object v4, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    const-string v5, "|"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v3, Lcom/autonavi/aps/amapapi/restruct/d;->c:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1001
    iget-object v4, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    const-string v5, "|"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Lcom/autonavi/aps/amapapi/restruct/d;->a()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    :cond_6
    :goto_5
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_3

    .line 1010
    :cond_7
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_8

    .line 1011
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->deleteCharAt(I)Ljava/lang/StringBuilder;

    .line 1013
    :cond_8
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e;->f:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final n()Z
    .locals 3

    const/4 v0, 0x1

    .line 1026
    :try_start_0
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    if-eqz v1, :cond_1

    .line 1031
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getSimOperator()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    return v0

    .line 1035
    :cond_0
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->b:Landroid/telephony/TelephonyManager;

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getSimCountryIso()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_1

    return v0

    .line 1045
    :catchall_0
    :cond_1
    :try_start_1
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e;->h:Landroid/content/Context;

    invoke-static {v1}, Lcom/autonavi/aps/amapapi/utils/i;->c(Landroid/content/Context;)Landroid/net/NetworkInfo;

    move-result-object v1

    .line 1046
    invoke-static {v1}, Lcom/autonavi/aps/amapapi/utils/i;->a(Landroid/net/NetworkInfo;)I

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

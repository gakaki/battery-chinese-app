.class public final Lcom/amap/api/col/3sl/ay;
.super Lcom/amap/api/maps/offlinemap/OfflineMapCity;
.source "CityObject.java"

# interfaces
.implements Lcom/amap/api/col/3sl/bh;
.implements Lcom/amap/api/col/3sl/by;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/amap/api/col/3sl/ay;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final a:Lcom/amap/api/col/3sl/cc;

.field public final b:Lcom/amap/api/col/3sl/cc;

.field public final c:Lcom/amap/api/col/3sl/cc;

.field public final d:Lcom/amap/api/col/3sl/cc;

.field public final e:Lcom/amap/api/col/3sl/cc;

.field public final f:Lcom/amap/api/col/3sl/cc;

.field public final g:Lcom/amap/api/col/3sl/cc;

.field public final h:Lcom/amap/api/col/3sl/cc;

.field public final i:Lcom/amap/api/col/3sl/cc;

.field public final j:Lcom/amap/api/col/3sl/cc;

.field public final k:Lcom/amap/api/col/3sl/cc;

.field l:Lcom/amap/api/col/3sl/cc;

.field m:Landroid/content/Context;

.field n:Z

.field private o:Ljava/lang/String;

.field private p:Ljava/lang/String;

.field private q:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 697
    new-instance v0, Lcom/amap/api/col/3sl/ay$2;

    invoke-direct {v0}, Lcom/amap/api/col/3sl/ay$2;-><init>()V

    sput-object v0, Lcom/amap/api/col/3sl/ay;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;I)V
    .locals 2

    .line 111
    invoke-direct {p0}, Lcom/amap/api/maps/offlinemap/OfflineMapCity;-><init>()V

    .line 38
    new-instance v0, Lcom/amap/api/col/3sl/ce;

    invoke-direct {v0, p0}, Lcom/amap/api/col/3sl/ce;-><init>(Lcom/amap/api/col/3sl/ay;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->a:Lcom/amap/api/col/3sl/cc;

    .line 39
    new-instance v0, Lcom/amap/api/col/3sl/cl;

    invoke-direct {v0, p0}, Lcom/amap/api/col/3sl/cl;-><init>(Lcom/amap/api/col/3sl/ay;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->b:Lcom/amap/api/col/3sl/cc;

    .line 40
    new-instance v0, Lcom/amap/api/col/3sl/ch;

    invoke-direct {v0, p0}, Lcom/amap/api/col/3sl/ch;-><init>(Lcom/amap/api/col/3sl/ay;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->c:Lcom/amap/api/col/3sl/cc;

    .line 41
    new-instance v0, Lcom/amap/api/col/3sl/cj;

    invoke-direct {v0, p0}, Lcom/amap/api/col/3sl/cj;-><init>(Lcom/amap/api/col/3sl/ay;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->d:Lcom/amap/api/col/3sl/cc;

    .line 42
    new-instance v0, Lcom/amap/api/col/3sl/ck;

    invoke-direct {v0, p0}, Lcom/amap/api/col/3sl/ck;-><init>(Lcom/amap/api/col/3sl/ay;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->e:Lcom/amap/api/col/3sl/cc;

    .line 43
    new-instance v0, Lcom/amap/api/col/3sl/cd;

    invoke-direct {v0, p0}, Lcom/amap/api/col/3sl/cd;-><init>(Lcom/amap/api/col/3sl/ay;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->f:Lcom/amap/api/col/3sl/cc;

    .line 44
    new-instance v0, Lcom/amap/api/col/3sl/ci;

    invoke-direct {v0, p0}, Lcom/amap/api/col/3sl/ci;-><init>(Lcom/amap/api/col/3sl/ay;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->g:Lcom/amap/api/col/3sl/cc;

    .line 45
    new-instance v0, Lcom/amap/api/col/3sl/cf;

    const/4 v1, -0x1

    invoke-direct {v0, v1, p0}, Lcom/amap/api/col/3sl/cf;-><init>(ILcom/amap/api/col/3sl/ay;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->h:Lcom/amap/api/col/3sl/cc;

    .line 48
    new-instance v0, Lcom/amap/api/col/3sl/cf;

    const/16 v1, 0x65

    invoke-direct {v0, v1, p0}, Lcom/amap/api/col/3sl/cf;-><init>(ILcom/amap/api/col/3sl/ay;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->i:Lcom/amap/api/col/3sl/cc;

    .line 49
    new-instance v0, Lcom/amap/api/col/3sl/cf;

    const/16 v1, 0x66

    invoke-direct {v0, v1, p0}, Lcom/amap/api/col/3sl/cf;-><init>(ILcom/amap/api/col/3sl/ay;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->j:Lcom/amap/api/col/3sl/cc;

    .line 50
    new-instance v0, Lcom/amap/api/col/3sl/cf;

    const/16 v1, 0x67

    invoke-direct {v0, v1, p0}, Lcom/amap/api/col/3sl/cf;-><init>(ILcom/amap/api/col/3sl/ay;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->k:Lcom/amap/api/col/3sl/cc;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->o:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->p:Ljava/lang/String;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/ay;->n:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/amap/api/col/3sl/ay;->q:J

    iput-object p1, p0, Lcom/amap/api/col/3sl/ay;->m:Landroid/content/Context;

    .line 113
    invoke-virtual {p0, p2}, Lcom/amap/api/col/3sl/ay;->a(I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/amap/api/maps/offlinemap/OfflineMapCity;)V
    .locals 2

    .line 87
    invoke-virtual {p2}, Lcom/amap/api/maps/offlinemap/OfflineMapCity;->getState()I

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/amap/api/col/3sl/ay;-><init>(Landroid/content/Context;I)V

    .line 88
    invoke-virtual {p2}, Lcom/amap/api/maps/offlinemap/OfflineMapCity;->getCity()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/ay;->setCity(Ljava/lang/String;)V

    .line 89
    invoke-virtual {p2}, Lcom/amap/api/maps/offlinemap/OfflineMapCity;->getUrl()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/ay;->setUrl(Ljava/lang/String;)V

    .line 90
    invoke-virtual {p2}, Lcom/amap/api/maps/offlinemap/OfflineMapCity;->getState()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/ay;->setState(I)V

    .line 91
    invoke-virtual {p2}, Lcom/amap/api/maps/offlinemap/OfflineMapCity;->getcompleteCode()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/ay;->setCompleteCode(I)V

    .line 92
    invoke-virtual {p2}, Lcom/amap/api/maps/offlinemap/OfflineMapCity;->getAdcode()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/ay;->setAdcode(Ljava/lang/String;)V

    .line 93
    invoke-virtual {p2}, Lcom/amap/api/maps/offlinemap/OfflineMapCity;->getVersion()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/ay;->setVersion(Ljava/lang/String;)V

    .line 94
    invoke-virtual {p2}, Lcom/amap/api/maps/offlinemap/OfflineMapCity;->getSize()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/amap/api/col/3sl/ay;->setSize(J)V

    .line 95
    invoke-virtual {p2}, Lcom/amap/api/maps/offlinemap/OfflineMapCity;->getCode()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/ay;->setCode(Ljava/lang/String;)V

    .line 96
    invoke-virtual {p2}, Lcom/amap/api/maps/offlinemap/OfflineMapCity;->getJianpin()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/ay;->setJianpin(Ljava/lang/String;)V

    .line 97
    invoke-virtual {p2}, Lcom/amap/api/maps/offlinemap/OfflineMapCity;->getPinyin()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/ay;->setPinyin(Ljava/lang/String;)V

    .line 100
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ay;->s()V

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 2

    .line 688
    invoke-direct {p0, p1}, Lcom/amap/api/maps/offlinemap/OfflineMapCity;-><init>(Landroid/os/Parcel;)V

    .line 38
    new-instance v0, Lcom/amap/api/col/3sl/ce;

    invoke-direct {v0, p0}, Lcom/amap/api/col/3sl/ce;-><init>(Lcom/amap/api/col/3sl/ay;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->a:Lcom/amap/api/col/3sl/cc;

    .line 39
    new-instance v0, Lcom/amap/api/col/3sl/cl;

    invoke-direct {v0, p0}, Lcom/amap/api/col/3sl/cl;-><init>(Lcom/amap/api/col/3sl/ay;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->b:Lcom/amap/api/col/3sl/cc;

    .line 40
    new-instance v0, Lcom/amap/api/col/3sl/ch;

    invoke-direct {v0, p0}, Lcom/amap/api/col/3sl/ch;-><init>(Lcom/amap/api/col/3sl/ay;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->c:Lcom/amap/api/col/3sl/cc;

    .line 41
    new-instance v0, Lcom/amap/api/col/3sl/cj;

    invoke-direct {v0, p0}, Lcom/amap/api/col/3sl/cj;-><init>(Lcom/amap/api/col/3sl/ay;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->d:Lcom/amap/api/col/3sl/cc;

    .line 42
    new-instance v0, Lcom/amap/api/col/3sl/ck;

    invoke-direct {v0, p0}, Lcom/amap/api/col/3sl/ck;-><init>(Lcom/amap/api/col/3sl/ay;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->e:Lcom/amap/api/col/3sl/cc;

    .line 43
    new-instance v0, Lcom/amap/api/col/3sl/cd;

    invoke-direct {v0, p0}, Lcom/amap/api/col/3sl/cd;-><init>(Lcom/amap/api/col/3sl/ay;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->f:Lcom/amap/api/col/3sl/cc;

    .line 44
    new-instance v0, Lcom/amap/api/col/3sl/ci;

    invoke-direct {v0, p0}, Lcom/amap/api/col/3sl/ci;-><init>(Lcom/amap/api/col/3sl/ay;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->g:Lcom/amap/api/col/3sl/cc;

    .line 45
    new-instance v0, Lcom/amap/api/col/3sl/cf;

    const/4 v1, -0x1

    invoke-direct {v0, v1, p0}, Lcom/amap/api/col/3sl/cf;-><init>(ILcom/amap/api/col/3sl/ay;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->h:Lcom/amap/api/col/3sl/cc;

    .line 48
    new-instance v0, Lcom/amap/api/col/3sl/cf;

    const/16 v1, 0x65

    invoke-direct {v0, v1, p0}, Lcom/amap/api/col/3sl/cf;-><init>(ILcom/amap/api/col/3sl/ay;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->i:Lcom/amap/api/col/3sl/cc;

    .line 49
    new-instance v0, Lcom/amap/api/col/3sl/cf;

    const/16 v1, 0x66

    invoke-direct {v0, v1, p0}, Lcom/amap/api/col/3sl/cf;-><init>(ILcom/amap/api/col/3sl/ay;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->j:Lcom/amap/api/col/3sl/cc;

    .line 50
    new-instance v0, Lcom/amap/api/col/3sl/cf;

    const/16 v1, 0x67

    invoke-direct {v0, v1, p0}, Lcom/amap/api/col/3sl/cf;-><init>(ILcom/amap/api/col/3sl/ay;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->k:Lcom/amap/api/col/3sl/cc;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->o:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->p:Ljava/lang/String;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/ay;->n:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/amap/api/col/3sl/ay;->q:J

    .line 689
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/ay;->p:Ljava/lang/String;

    return-void
.end method

.method private A()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->o:Ljava/lang/String;

    .line 546
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->o:Ljava/lang/String;

    const-string v1, "."

    .line 549
    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private B()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->o:Ljava/lang/String;

    .line 553
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 556
    :cond_0
    invoke-direct {p0}, Lcom/amap/api/col/3sl/ay;->A()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2e

    .line 557
    invoke-virtual {v0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private C()Z
    .locals 1

    .line 632
    invoke-static {}, Lcom/amap/api/col/3sl/bw;->a()J

    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ay;->getSize()J

    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ay;->getcompleteCode()I

    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ay;->getSize()J

    const/4 v0, 0x0

    return v0
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/ay;)J
    .locals 2

    .line 31
    iget-wide v0, p0, Lcom/amap/api/col/3sl/ay;->q:J

    return-wide v0
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/ay;J)J
    .locals 0

    .line 31
    iput-wide p1, p0, Lcom/amap/api/col/3sl/ay;->q:J

    return-wide p1
.end method

.method private a(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V
    .locals 8

    .line 573
    new-instance v0, Lcom/amap/api/col/3sl/bq;

    invoke-direct {v0}, Lcom/amap/api/col/3sl/bq;-><init>()V

    .line 574
    invoke-static {p1}, Lcom/amap/api/col/3sl/bw;->a(Ljava/io/File;)J

    move-result-wide v5

    const-wide/16 v3, -0x1

    .line 575
    new-instance v7, Lcom/amap/api/col/3sl/ay$1;

    invoke-direct {v7, p0, p3, p1}, Lcom/amap/api/col/3sl/ay$1;-><init>(Lcom/amap/api/col/3sl/ay;Ljava/lang/String;Ljava/io/File;)V

    move-object v1, p1

    move-object v2, p2

    invoke-virtual/range {v0 .. v7}, Lcom/amap/api/col/3sl/bq;->a(Ljava/io/File;Ljava/io/File;JJLcom/amap/api/col/3sl/bq$a;)J

    return-void
.end method

.method private z()V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->m:Landroid/content/Context;

    .line 288
    invoke-static {v0}, Lcom/amap/api/col/3sl/az;->a(Landroid/content/Context;)Lcom/amap/api/col/3sl/az;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 290
    invoke-virtual {v0, p0}, Lcom/amap/api/col/3sl/az;->a(Lcom/amap/api/col/3sl/ay;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->p:Ljava/lang/String;

    return-object v0
.end method

.method public final a(I)V
    .locals 1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_7

    if-eqz p1, :cond_6

    const/4 v0, 0x1

    if-eq p1, v0, :cond_5

    const/4 v0, 0x2

    if-eq p1, v0, :cond_4

    const/4 v0, 0x3

    if-eq p1, v0, :cond_3

    const/4 v0, 0x4

    if-eq p1, v0, :cond_2

    const/4 v0, 0x6

    if-eq p1, v0, :cond_1

    const/4 v0, 0x7

    if-eq p1, v0, :cond_0

    packed-switch p1, :pswitch_data_0

    if-gez p1, :cond_8

    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->h:Lcom/amap/api/col/3sl/cc;

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    goto :goto_0

    :pswitch_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->k:Lcom/amap/api/col/3sl/cc;

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    goto :goto_0

    :pswitch_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->j:Lcom/amap/api/col/3sl/cc;

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    goto :goto_0

    :pswitch_2
    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->i:Lcom/amap/api/col/3sl/cc;

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->g:Lcom/amap/api/col/3sl/cc;

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->a:Lcom/amap/api/col/3sl/cc;

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->f:Lcom/amap/api/col/3sl/cc;

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->d:Lcom/amap/api/col/3sl/cc;

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    goto :goto_0

    :cond_4
    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->b:Lcom/amap/api/col/3sl/cc;

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    goto :goto_0

    :cond_5
    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->e:Lcom/amap/api/col/3sl/cc;

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    goto :goto_0

    :cond_6
    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->c:Lcom/amap/api/col/3sl/cc;

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    goto :goto_0

    :cond_7
    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->h:Lcom/amap/api/col/3sl/cc;

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    .line 168
    :cond_8
    :goto_0
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/ay;->setState(I)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x65
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final a(J)V
    .locals 7

    .line 451
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/amap/api/col/3sl/ay;->q:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1f4

    cmp-long v6, v2, v4

    if-lez v6, :cond_1

    long-to-int p2, p1

    .line 454
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ay;->getcompleteCode()I

    move-result p1

    if-le p2, p1, :cond_0

    .line 455
    invoke-virtual {p0, p2}, Lcom/amap/api/col/3sl/ay;->setCompleteCode(I)V

    .line 456
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ay;->d()V

    :cond_0
    iput-wide v0, p0, Lcom/amap/api/col/3sl/ay;->q:J

    :cond_1
    return-void
.end method

.method public final a(JJ)V
    .locals 2

    const-wide/16 v0, 0x64

    mul-long p3, p3, v0

    .line 356
    div-long/2addr p3, p1

    long-to-int p1, p3

    .line 368
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ay;->getcompleteCode()I

    move-result p2

    if-eq p1, p2, :cond_0

    .line 369
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/ay;->setCompleteCode(I)V

    .line 370
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ay;->d()V

    :cond_0
    return-void
.end method

.method public final a(Lcom/amap/api/col/3sl/bz$a;)V
    .locals 2

    .line 388
    sget-object v0, Lcom/amap/api/col/3sl/ay$3;->a:[I

    invoke-virtual {p1}, Lcom/amap/api/col/3sl/bz$a;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    const/4 p1, 0x6

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/ay;->i:Lcom/amap/api/col/3sl/cc;

    .line 396
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/cc;->b()I

    move-result p1

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3sl/ay;->k:Lcom/amap/api/col/3sl/cc;

    .line 393
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/cc;->b()I

    move-result p1

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lcom/amap/api/col/3sl/ay;->j:Lcom/amap/api/col/3sl/cc;

    .line 390
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/cc;->b()I

    move-result p1

    :goto_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    iget-object v1, p0, Lcom/amap/api/col/3sl/ay;->c:Lcom/amap/api/col/3sl/cc;

    .line 402
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    iget-object v1, p0, Lcom/amap/api/col/3sl/ay;->b:Lcom/amap/api/col/3sl/cc;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    .line 408
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/cc;->a(I)V

    return-void
.end method

.method public final a(Lcom/amap/api/col/3sl/cc;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    .line 175
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/cc;->b()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/ay;->setState(I)V

    return-void
.end method

.method public final a(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/ay;->p:Ljava/lang/String;

    return-void
.end method

.method public final b(I)Lcom/amap/api/col/3sl/cc;
    .locals 0

    packed-switch p1, :pswitch_data_0

    iget-object p1, p0, Lcom/amap/api/col/3sl/ay;->h:Lcom/amap/api/col/3sl/cc;

    return-object p1

    :pswitch_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/ay;->k:Lcom/amap/api/col/3sl/cc;

    return-object p1

    :pswitch_1
    iget-object p1, p0, Lcom/amap/api/col/3sl/ay;->j:Lcom/amap/api/col/3sl/cc;

    return-object p1

    :pswitch_2
    iget-object p1, p0, Lcom/amap/api/col/3sl/ay;->i:Lcom/amap/api/col/3sl/cc;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x65
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final b()Ljava/lang/String;
    .locals 1

    .line 77
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ay;->getUrl()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final b(Ljava/lang/String;)V
    .locals 4

    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    iget-object v1, p0, Lcom/amap/api/col/3sl/ay;->e:Lcom/amap/api/col/3sl/cc;

    .line 469
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    iput-object p1, p0, Lcom/amap/api/col/3sl/ay;->p:Ljava/lang/String;

    .line 477
    invoke-direct {p0}, Lcom/amap/api/col/3sl/ay;->A()Ljava/lang/String;

    move-result-object p1

    .line 479
    invoke-direct {p0}, Lcom/amap/api/col/3sl/ay;->B()Ljava/lang/String;

    move-result-object v0

    .line 481
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 482
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 490
    :cond_0
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 491
    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/amap/api/col/3sl/ay;->m:Landroid/content/Context;

    invoke-static {v3}, Lcom/amap/api/col/3sl/dy;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "map/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 494
    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcom/amap/api/col/3sl/ay;->m:Landroid/content/Context;

    invoke-static {v3}, Lcom/amap/api/col/3sl/dy;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 495
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_1

    .line 496
    invoke-virtual {v2}, Ljava/io/File;->mkdir()Z

    move-result v2

    if-nez v2, :cond_1

    return-void

    .line 500
    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_2

    .line 501
    invoke-virtual {v0}, Ljava/io/File;->mkdir()Z

    move-result v2

    if-nez v2, :cond_2

    return-void

    .line 506
    :cond_2
    invoke-direct {p0, v1, v0, p1}, Lcom/amap/api/col/3sl/ay;->a(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    return-void

    .line 483
    :cond_3
    :goto_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ay;->q()V

    return-void
.end method

.method public final c()Lcom/amap/api/col/3sl/cc;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    return-object v0
.end method

.method public final d()V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->m:Landroid/content/Context;

    .line 186
    invoke-static {v0}, Lcom/amap/api/col/3sl/az;->a(Landroid/content/Context;)Lcom/amap/api/col/3sl/az;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 188
    invoke-virtual {v0, p0}, Lcom/amap/api/col/3sl/az;->c(Lcom/amap/api/col/3sl/ay;)V

    :cond_0
    return-void
.end method

.method public final describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final e()V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->m:Landroid/content/Context;

    .line 198
    invoke-static {v0}, Lcom/amap/api/col/3sl/az;->a(Landroid/content/Context;)Lcom/amap/api/col/3sl/az;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 200
    invoke-virtual {v0, p0}, Lcom/amap/api/col/3sl/az;->e(Lcom/amap/api/col/3sl/ay;)V

    .line 201
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ay;->d()V

    :cond_0
    return-void
.end method

.method public final f()V
    .locals 2

    .line 217
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ay;->c()Lcom/amap/api/col/3sl/cc;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/cc;->b()I

    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    iget-object v1, p0, Lcom/amap/api/col/3sl/ay;->d:Lcom/amap/api/col/3sl/cc;

    .line 219
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    .line 221
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/cc;->d()V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    iget-object v1, p0, Lcom/amap/api/col/3sl/ay;->c:Lcom/amap/api/col/3sl/cc;

    .line 222
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    .line 224
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/cc;->e()V

    return-void

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    iget-object v1, p0, Lcom/amap/api/col/3sl/ay;->g:Lcom/amap/api/col/3sl/cc;

    .line 225
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    iget-object v1, p0, Lcom/amap/api/col/3sl/ay;->h:Lcom/amap/api/col/3sl/cc;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    iget-object v1, p0, Lcom/amap/api/col/3sl/ay;->j:Lcom/amap/api/col/3sl/cc;

    .line 229
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    iget-object v1, p0, Lcom/amap/api/col/3sl/ay;->i:Lcom/amap/api/col/3sl/cc;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    iget-object v1, p0, Lcom/amap/api/col/3sl/ay;->k:Lcom/amap/api/col/3sl/cc;

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/cc;->a(Lcom/amap/api/col/3sl/cc;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_0

    .line 233
    :cond_3
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ay;->c()Lcom/amap/api/col/3sl/cc;

    move-result-object v0

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/cc;->h()V

    return-void

    :cond_4
    :goto_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    .line 230
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/cc;->c()V

    return-void

    .line 227
    :cond_5
    :goto_1
    invoke-direct {p0}, Lcom/amap/api/col/3sl/ay;->z()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/ay;->n:Z

    return-void
.end method

.method public final g()V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    .line 241
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/cc;->e()V

    return-void
.end method

.method public final h()V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    iget-object v1, p0, Lcom/amap/api/col/3sl/ay;->k:Lcom/amap/api/col/3sl/cc;

    .line 249
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/cc;->b()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/cc;->a(I)V

    return-void
.end method

.method public final i()V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    .line 259
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/cc;->a()V

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/ay;->n:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    .line 263
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/cc;->h()V

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/ay;->n:Z

    return-void
.end method

.method public final j()V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    iget-object v1, p0, Lcom/amap/api/col/3sl/ay;->f:Lcom/amap/api/col/3sl/cc;

    .line 273
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    .line 279
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/cc;->f()V

    return-void
.end method

.method public final k()V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->m:Landroid/content/Context;

    .line 303
    invoke-static {v0}, Lcom/amap/api/col/3sl/az;->a(Landroid/content/Context;)Lcom/amap/api/col/3sl/az;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 305
    invoke-virtual {v0, p0}, Lcom/amap/api/col/3sl/az;->b(Lcom/amap/api/col/3sl/ay;)V

    :cond_0
    return-void
.end method

.method public final l()V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->m:Landroid/content/Context;

    .line 327
    invoke-static {v0}, Lcom/amap/api/col/3sl/az;->a(Landroid/content/Context;)Lcom/amap/api/col/3sl/az;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 329
    invoke-virtual {v0, p0}, Lcom/amap/api/col/3sl/az;->d(Lcom/amap/api/col/3sl/ay;)V

    :cond_0
    return-void
.end method

.method public final m()V
    .locals 2

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/amap/api/col/3sl/ay;->q:J

    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    iget-object v1, p0, Lcom/amap/api/col/3sl/ay;->b:Lcom/amap/api/col/3sl/cc;

    .line 346
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    .line 350
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/cc;->c()V

    return-void
.end method

.method public final n()V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    iget-object v1, p0, Lcom/amap/api/col/3sl/ay;->c:Lcom/amap/api/col/3sl/cc;

    .line 377
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    .line 380
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/cc;->g()V

    return-void
.end method

.method public final o()V
    .locals 0

    .line 416
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ay;->e()V

    return-void
.end method

.method public final p()V
    .locals 2

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/amap/api/col/3sl/ay;->q:J

    const/4 v0, 0x0

    .line 426
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/ay;->setCompleteCode(I)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    iget-object v1, p0, Lcom/amap/api/col/3sl/ay;->e:Lcom/amap/api/col/3sl/cc;

    .line 428
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    .line 434
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/cc;->c()V

    return-void
.end method

.method public final q()V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    iget-object v1, p0, Lcom/amap/api/col/3sl/ay;->e:Lcom/amap/api/col/3sl/cc;

    .line 439
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    iget-object v1, p0, Lcom/amap/api/col/3sl/ay;->h:Lcom/amap/api/col/3sl/cc;

    .line 445
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/cc;->b()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/cc;->a(I)V

    return-void
.end method

.method public final r()V
    .locals 0

    .line 516
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ay;->e()V

    return-void
.end method

.method protected final s()V
    .locals 4

    .line 523
    sget-object v0, Lcom/amap/api/col/3sl/az;->a:Ljava/lang/String;

    .line 525
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ay;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/3sl/bw;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, ".zip.tmp"

    if-eqz v1, :cond_0

    .line 527
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->o:Ljava/lang/String;

    return-void

    .line 529
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ay;->getPinyin()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/ay;->o:Ljava/lang/String;

    return-void
.end method

.method public final t()Lcom/amap/api/col/3sl/bj;
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/ay;->l:Lcom/amap/api/col/3sl/cc;

    .line 641
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/cc;->b()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/ay;->setState(I)V

    .line 642
    new-instance v0, Lcom/amap/api/col/3sl/bj;

    iget-object v1, p0, Lcom/amap/api/col/3sl/ay;->m:Landroid/content/Context;

    invoke-direct {v0, p0, v1}, Lcom/amap/api/col/3sl/bj;-><init>(Lcom/amap/api/maps/offlinemap/OfflineMapCity;Landroid/content/Context;)V

    .line 643
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ay;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/bj;->a(Ljava/lang/String;)V

    .line 644
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ay;->a()Ljava/lang/String;

    return-object v0
.end method

.method public final u()Z
    .locals 1

    .line 712
    invoke-direct {p0}, Lcom/amap/api/col/3sl/ay;->C()Z

    move-result v0

    return v0
.end method

.method public final v()Ljava/lang/String;
    .locals 2

    .line 721
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 722
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ay;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/3sl/bw;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 724
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    .line 726
    :cond_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ay;->getPinyin()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :goto_0
    const-string v1, ".zip"

    .line 728
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 730
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final w()Ljava/lang/String;
    .locals 1

    .line 736
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ay;->getAdcode()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 678
    invoke-super {p0, p1, p2}, Lcom/amap/api/maps/offlinemap/OfflineMapCity;->writeToParcel(Landroid/os/Parcel;I)V

    iget-object p2, p0, Lcom/amap/api/col/3sl/ay;->p:Ljava/lang/String;

    .line 679
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method

.method public final x()Ljava/lang/String;
    .locals 1

    .line 741
    invoke-direct {p0}, Lcom/amap/api/col/3sl/ay;->A()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final y()Ljava/lang/String;
    .locals 1

    .line 746
    invoke-direct {p0}, Lcom/amap/api/col/3sl/ay;->B()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

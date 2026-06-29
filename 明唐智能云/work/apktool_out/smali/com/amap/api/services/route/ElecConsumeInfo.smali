.class public Lcom/amap/api/services/route/ElecConsumeInfo;
.super Ljava/lang/Object;
.source "ElecConsumeInfo.java"


# instance fields
.field private a:I

.field private b:I

.field private c:Lcom/amap/api/services/core/LatLonPoint;

.field private d:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/services/route/ElecConsumeInfo;->d:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getConsumeEnergy()I
    .locals 1

    .line 41
    iget v0, p0, Lcom/amap/api/services/route/ElecConsumeInfo;->a:I

    return v0
.end method

.method public getLeftEnergy()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 101
    iget-object v0, p0, Lcom/amap/api/services/route/ElecConsumeInfo;->d:Ljava/util/List;

    return-object v0
.end method

.method public getRunOutPoint()Lcom/amap/api/services/core/LatLonPoint;
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/amap/api/services/route/ElecConsumeInfo;->c:Lcom/amap/api/services/core/LatLonPoint;

    return-object v0
.end method

.method public getRunOutStepIndex()I
    .locals 1

    .line 61
    iget v0, p0, Lcom/amap/api/services/route/ElecConsumeInfo;->b:I

    return v0
.end method

.method public setConsumeEnergy(I)V
    .locals 0

    .line 51
    iput p1, p0, Lcom/amap/api/services/route/ElecConsumeInfo;->a:I

    return-void
.end method

.method public setLeftEnergy(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 111
    iput-object p1, p0, Lcom/amap/api/services/route/ElecConsumeInfo;->d:Ljava/util/List;

    return-void
.end method

.method public setRunOutPoint(Lcom/amap/api/services/core/LatLonPoint;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lcom/amap/api/services/route/ElecConsumeInfo;->c:Lcom/amap/api/services/core/LatLonPoint;

    return-void
.end method

.method public setRunOutStepIndex(I)V
    .locals 0

    .line 71
    iput p1, p0, Lcom/amap/api/services/route/ElecConsumeInfo;->b:I

    return-void
.end method

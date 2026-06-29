.class public Lcom/amap/api/services/route/BusPathV2;
.super Lcom/amap/api/services/route/Path;
.source "BusPathV2.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/amap/api/services/route/BusPathV2;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private a:F

.field private b:Z

.field private c:F

.field private d:F

.field private e:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/services/route/BusStepV2;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 168
    new-instance v0, Lcom/amap/api/services/route/BusPathV2$1;

    invoke-direct {v0}, Lcom/amap/api/services/route/BusPathV2$1;-><init>()V

    sput-object v0, Lcom/amap/api/services/route/BusPathV2;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 162
    invoke-direct {p0}, Lcom/amap/api/services/route/Path;-><init>()V

    .line 18
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/services/route/BusPathV2;->e:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 2

    .line 146
    invoke-direct {p0, p1}, Lcom/amap/api/services/route/Path;-><init>(Landroid/os/Parcel;)V

    .line 18
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/services/route/BusPathV2;->e:Ljava/util/List;

    .line 147
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v0

    iput v0, p0, Lcom/amap/api/services/route/BusPathV2;->a:F

    const/4 v0, 0x1

    new-array v0, v0, [Z

    .line 149
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readBooleanArray([Z)V

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    iput-boolean v0, p0, Lcom/amap/api/services/route/BusPathV2;->b:Z

    .line 151
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v0

    iput v0, p0, Lcom/amap/api/services/route/BusPathV2;->c:F

    .line 152
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v0

    iput v0, p0, Lcom/amap/api/services/route/BusPathV2;->d:F

    .line 153
    sget-object v0, Lcom/amap/api/services/route/BusStepV2;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/services/route/BusPathV2;->e:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getBusDistance()F
    .locals 1

    iget v0, p0, Lcom/amap/api/services/route/BusPathV2;->d:F

    return v0
.end method

.method public getCost()F
    .locals 1

    iget v0, p0, Lcom/amap/api/services/route/BusPathV2;->a:F

    return v0
.end method

.method public getSteps()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/amap/api/services/route/BusStepV2;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/services/route/BusPathV2;->e:Ljava/util/List;

    return-object v0
.end method

.method public getWalkDistance()F
    .locals 1

    iget v0, p0, Lcom/amap/api/services/route/BusPathV2;->c:F

    return v0
.end method

.method public isNightBus()Z
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/services/route/BusPathV2;->b:Z

    return v0
.end method

.method public setBusDistance(F)V
    .locals 0

    iput p1, p0, Lcom/amap/api/services/route/BusPathV2;->d:F

    return-void
.end method

.method public setCost(F)V
    .locals 0

    iput p1, p0, Lcom/amap/api/services/route/BusPathV2;->a:F

    return-void
.end method

.method public setNightBus(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/services/route/BusPathV2;->b:Z

    return-void
.end method

.method public setSteps(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/services/route/BusStepV2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/amap/api/services/route/BusPathV2;->e:Ljava/util/List;

    return-void
.end method

.method public setWalkDistance(F)V
    .locals 0

    iput p1, p0, Lcom/amap/api/services/route/BusPathV2;->c:F

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2

    .line 132
    invoke-super {p0, p1, p2}, Lcom/amap/api/services/route/Path;->writeToParcel(Landroid/os/Parcel;I)V

    iget p2, p0, Lcom/amap/api/services/route/BusPathV2;->a:F

    .line 133
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    const/4 p2, 0x1

    new-array p2, p2, [Z

    const/4 v0, 0x0

    iget-boolean v1, p0, Lcom/amap/api/services/route/BusPathV2;->b:Z

    aput-boolean v1, p2, v0

    .line 134
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeBooleanArray([Z)V

    iget p2, p0, Lcom/amap/api/services/route/BusPathV2;->c:F

    .line 135
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    iget p2, p0, Lcom/amap/api/services/route/BusPathV2;->d:F

    .line 136
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    iget-object p2, p0, Lcom/amap/api/services/route/BusPathV2;->e:Ljava/util/List;

    .line 137
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    return-void
.end method

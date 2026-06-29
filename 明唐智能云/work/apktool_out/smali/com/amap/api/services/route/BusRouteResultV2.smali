.class public Lcom/amap/api/services/route/BusRouteResultV2;
.super Lcom/amap/api/services/route/RouteResult;
.source "BusRouteResultV2.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/amap/api/services/route/BusRouteResultV2;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private a:F

.field private b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/services/route/BusPathV2;",
            ">;"
        }
    .end annotation
.end field

.field private c:Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;

.field private d:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 140
    new-instance v0, Lcom/amap/api/services/route/BusRouteResultV2$1;

    invoke-direct {v0}, Lcom/amap/api/services/route/BusRouteResultV2$1;-><init>()V

    sput-object v0, Lcom/amap/api/services/route/BusRouteResultV2;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 133
    invoke-direct {p0}, Lcom/amap/api/services/route/RouteResult;-><init>()V

    .line 17
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/services/route/BusRouteResultV2;->b:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 120
    invoke-direct {p0, p1}, Lcom/amap/api/services/route/RouteResult;-><init>(Landroid/os/Parcel;)V

    .line 17
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/services/route/BusRouteResultV2;->b:Ljava/util/List;

    .line 121
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v0

    iput v0, p0, Lcom/amap/api/services/route/BusRouteResultV2;->a:F

    .line 122
    sget-object v0, Lcom/amap/api/services/route/BusPathV2;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/route/BusRouteResultV2;->b:Ljava/util/List;

    .line 123
    const-class v0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;

    iput-object v0, p0, Lcom/amap/api/services/route/BusRouteResultV2;->c:Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;

    .line 124
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result p1

    iput p1, p0, Lcom/amap/api/services/route/BusRouteResultV2;->d:F

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getBusQuery()Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/amap/api/services/route/BusRouteResultV2;->c:Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;

    return-object v0
.end method

.method public getDistance()F
    .locals 1

    .line 82
    iget v0, p0, Lcom/amap/api/services/route/BusRouteResultV2;->d:F

    return v0
.end method

.method public getPaths()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/amap/api/services/route/BusPathV2;",
            ">;"
        }
    .end annotation

    .line 46
    iget-object v0, p0, Lcom/amap/api/services/route/BusRouteResultV2;->b:Ljava/util/List;

    return-object v0
.end method

.method public getTaxiCost()F
    .locals 1

    .line 28
    iget v0, p0, Lcom/amap/api/services/route/BusRouteResultV2;->a:F

    return v0
.end method

.method public setBusQuery(Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;)V
    .locals 0

    .line 73
    iput-object p1, p0, Lcom/amap/api/services/route/BusRouteResultV2;->c:Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;

    return-void
.end method

.method public setDistance(F)V
    .locals 0

    .line 91
    iput p1, p0, Lcom/amap/api/services/route/BusRouteResultV2;->d:F

    return-void
.end method

.method public setPaths(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/services/route/BusPathV2;",
            ">;)V"
        }
    .end annotation

    .line 55
    iput-object p1, p0, Lcom/amap/api/services/route/BusRouteResultV2;->b:Ljava/util/List;

    return-void
.end method

.method public setTaxiCost(F)V
    .locals 0

    .line 37
    iput p1, p0, Lcom/amap/api/services/route/BusRouteResultV2;->a:F

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    .line 107
    invoke-super {p0, p1, p2}, Lcom/amap/api/services/route/RouteResult;->writeToParcel(Landroid/os/Parcel;I)V

    .line 108
    iget v0, p0, Lcom/amap/api/services/route/BusRouteResultV2;->a:F

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeFloat(F)V

    .line 109
    iget-object v0, p0, Lcom/amap/api/services/route/BusRouteResultV2;->b:Ljava/util/List;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    .line 110
    iget-object v0, p0, Lcom/amap/api/services/route/BusRouteResultV2;->c:Lcom/amap/api/services/route/RouteSearchV2$BusRouteQuery;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 111
    iget p2, p0, Lcom/amap/api/services/route/BusRouteResultV2;->d:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    return-void
.end method

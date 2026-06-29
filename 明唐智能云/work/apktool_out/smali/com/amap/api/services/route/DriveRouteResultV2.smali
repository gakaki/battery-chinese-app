.class public Lcom/amap/api/services/route/DriveRouteResultV2;
.super Lcom/amap/api/services/route/RouteResult;
.source "DriveRouteResultV2.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/amap/api/services/route/DriveRouteResultV2;",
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
            "Lcom/amap/api/services/route/DrivePathV2;",
            ">;"
        }
    .end annotation
.end field

.field private c:Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 120
    new-instance v0, Lcom/amap/api/services/route/DriveRouteResultV2$1;

    invoke-direct {v0}, Lcom/amap/api/services/route/DriveRouteResultV2$1;-><init>()V

    sput-object v0, Lcom/amap/api/services/route/DriveRouteResultV2;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 113
    invoke-direct {p0}, Lcom/amap/api/services/route/RouteResult;-><init>()V

    .line 15
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/services/route/DriveRouteResultV2;->b:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 100
    invoke-direct {p0, p1}, Lcom/amap/api/services/route/RouteResult;-><init>(Landroid/os/Parcel;)V

    .line 15
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/services/route/DriveRouteResultV2;->b:Ljava/util/List;

    .line 101
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v0

    iput v0, p0, Lcom/amap/api/services/route/DriveRouteResultV2;->a:F

    .line 102
    sget-object v0, Lcom/amap/api/services/route/DrivePathV2;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/route/DriveRouteResultV2;->b:Ljava/util/List;

    .line 103
    const-class v0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;

    .line 104
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 103
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;

    iput-object p1, p0, Lcom/amap/api/services/route/DriveRouteResultV2;->c:Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getDriveQuery()Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/amap/api/services/route/DriveRouteResultV2;->c:Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;

    return-object v0
.end method

.method public getPaths()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/amap/api/services/route/DrivePathV2;",
            ">;"
        }
    .end annotation

    .line 43
    iget-object v0, p0, Lcom/amap/api/services/route/DriveRouteResultV2;->b:Ljava/util/List;

    return-object v0
.end method

.method public getTaxiCost()F
    .locals 1

    .line 25
    iget v0, p0, Lcom/amap/api/services/route/DriveRouteResultV2;->a:F

    return v0
.end method

.method public setDriveQuery(Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;)V
    .locals 0

    .line 72
    iput-object p1, p0, Lcom/amap/api/services/route/DriveRouteResultV2;->c:Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;

    return-void
.end method

.method public setPaths(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/services/route/DrivePathV2;",
            ">;)V"
        }
    .end annotation

    .line 53
    iput-object p1, p0, Lcom/amap/api/services/route/DriveRouteResultV2;->b:Ljava/util/List;

    return-void
.end method

.method public setTaxiCost(F)V
    .locals 0

    .line 34
    iput p1, p0, Lcom/amap/api/services/route/DriveRouteResultV2;->a:F

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    .line 88
    invoke-super {p0, p1, p2}, Lcom/amap/api/services/route/RouteResult;->writeToParcel(Landroid/os/Parcel;I)V

    .line 89
    iget v0, p0, Lcom/amap/api/services/route/DriveRouteResultV2;->a:F

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeFloat(F)V

    .line 90
    iget-object v0, p0, Lcom/amap/api/services/route/DriveRouteResultV2;->b:Ljava/util/List;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    .line 91
    iget-object v0, p0, Lcom/amap/api/services/route/DriveRouteResultV2;->c:Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    return-void
.end method

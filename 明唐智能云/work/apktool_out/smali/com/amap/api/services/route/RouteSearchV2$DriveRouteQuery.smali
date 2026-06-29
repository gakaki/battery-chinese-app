.class public Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;
.super Ljava/lang/Object;
.source "RouteSearchV2.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/services/route/RouteSearchV2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DriveRouteQuery"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

.field private b:Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;

.field private c:I

.field private d:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/services/core/LatLonPoint;",
            ">;"
        }
    .end annotation
.end field

.field private e:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Lcom/amap/api/services/core/LatLonPoint;",
            ">;>;"
        }
    .end annotation
.end field

.field private f:Ljava/lang/String;

.field private g:Z

.field private h:I

.field private i:Ljava/lang/String;

.field private j:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 2057
    new-instance v0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery$1;

    invoke-direct {v0}, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery$1;-><init>()V

    sput-object v0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 2051
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1745
    sget-object v0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->DEFAULT:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    invoke-virtual {v0}, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->getValue()I

    move-result v0

    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->c:I

    const/4 v0, 0x1

    .line 1750
    iput-boolean v0, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->g:Z

    const/4 v1, 0x0

    .line 1752
    iput v1, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->h:I

    const/4 v1, 0x0

    .line 1757
    iput-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->i:Ljava/lang/String;

    .line 1763
    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->j:I

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 6

    .line 2024
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1745
    sget-object v0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->DEFAULT:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    invoke-virtual {v0}, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->getValue()I

    move-result v0

    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->c:I

    const/4 v0, 0x1

    .line 1750
    iput-boolean v0, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->g:Z

    const/4 v1, 0x0

    .line 1752
    iput v1, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->h:I

    const/4 v2, 0x0

    .line 1757
    iput-object v2, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->i:Ljava/lang/String;

    .line 1763
    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->j:I

    .line 2025
    const-class v3, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v3

    check-cast v3, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    iput-object v3, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    .line 2026
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    iput v3, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->c:I

    .line 2027
    sget-object v3, Lcom/amap/api/services/core/LatLonPoint;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v3}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v3

    iput-object v3, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->d:Ljava/util/List;

    .line 2028
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    if-nez v3, :cond_0

    .line 2030
    iput-object v2, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->e:Ljava/util/List;

    goto :goto_0

    .line 2032
    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->e:Ljava/util/List;

    :goto_0
    const/4 v2, 0x0

    :goto_1
    if-ge v2, v3, :cond_1

    .line 2035
    iget-object v4, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->e:Ljava/util/List;

    sget-object v5, Lcom/amap/api/services/core/LatLonPoint;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v5}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 2037
    :cond_1
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->f:Ljava/lang/String;

    .line 2038
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    if-ne v2, v0, :cond_2

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    :goto_2
    iput-boolean v0, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->g:Z

    .line 2039
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->h:I

    .line 2040
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->i:Ljava/lang/String;

    .line 2041
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->j:I

    return-void
.end method

.method public constructor <init>(Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;Ljava/util/List;Ljava/util/List;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;",
            "Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;",
            "Ljava/util/List<",
            "Lcom/amap/api/services/core/LatLonPoint;",
            ">;",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Lcom/amap/api/services/core/LatLonPoint;",
            ">;>;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 1775
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1745
    sget-object v0, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->DEFAULT:Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    invoke-virtual {v0}, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->getValue()I

    move-result v0

    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->c:I

    const/4 v0, 0x1

    .line 1750
    iput-boolean v0, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->g:Z

    const/4 v1, 0x0

    .line 1752
    iput v1, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->h:I

    const/4 v1, 0x0

    .line 1757
    iput-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->i:Ljava/lang/String;

    .line 1763
    iput v0, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->j:I

    .line 1776
    iput-object p1, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    .line 1777
    invoke-virtual {p2}, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->getValue()I

    move-result p1

    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->c:I

    .line 1778
    iput-object p3, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->d:Ljava/util/List;

    .line 1779
    iput-object p4, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->e:Ljava/util/List;

    .line 1780
    iput-object p5, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->f:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public clone()Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;
    .locals 9

    .line 2144
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "RouteSearchV2"

    const-string v2, "DriveRouteQueryclone"

    .line 2146
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/s/n;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 2148
    :goto_0
    new-instance v0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;

    iget-object v4, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->c:I

    invoke-static {v1}, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->fromValue(I)Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    move-result-object v5

    iget-object v6, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->d:Ljava/util/List;

    iget-object v7, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->e:Ljava/util/List;

    iget-object v8, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->f:Ljava/lang/String;

    move-object v3, v0

    invoke-direct/range {v3 .. v8}, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;-><init>(Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;Ljava/util/List;Ljava/util/List;Ljava/lang/String;)V

    .line 2149
    iget-boolean v1, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->g:Z

    invoke-virtual {v0, v1}, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->setUseFerry(Z)V

    .line 2150
    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->h:I

    invoke-virtual {v0, v1}, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->setCarType(I)V

    .line 2151
    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->i:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->setExclude(Ljava/lang/String;)V

    .line 2152
    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->j:I

    invoke-virtual {v0, v1}, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->setShowFields(I)V

    .line 2153
    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->b:Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;

    invoke-virtual {v0, v1}, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->setNewEnergy(Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;)V

    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 1742
    invoke-virtual {p0}, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->clone()Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;

    move-result-object v0

    return-object v0
.end method

.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    return v1

    .line 2100
    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_2

    return v1

    .line 2102
    :cond_2
    check-cast p1, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;

    .line 2103
    iget-object v2, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->f:Ljava/lang/String;

    if-nez v2, :cond_3

    .line 2104
    iget-object v2, p1, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->f:Ljava/lang/String;

    if-eqz v2, :cond_4

    return v1

    .line 2106
    :cond_3
    iget-object v3, p1, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->f:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    return v1

    .line 2108
    :cond_4
    iget-object v2, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->e:Ljava/util/List;

    if-nez v2, :cond_5

    .line 2109
    iget-object v2, p1, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->e:Ljava/util/List;

    if-eqz v2, :cond_6

    return v1

    .line 2111
    :cond_5
    iget-object v3, p1, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->e:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    return v1

    .line 2113
    :cond_6
    iget-object v2, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    if-nez v2, :cond_7

    .line 2114
    iget-object v2, p1, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    if-eqz v2, :cond_8

    return v1

    .line 2116
    :cond_7
    iget-object v3, p1, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    invoke-virtual {v2, v3}, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    return v1

    .line 2118
    :cond_8
    iget v2, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->c:I

    iget v3, p1, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->c:I

    if-eq v2, v3, :cond_9

    return v1

    .line 2120
    :cond_9
    iget-object v2, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->d:Ljava/util/List;

    if-nez v2, :cond_a

    .line 2121
    iget-object p1, p1, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->d:Ljava/util/List;

    if-eqz p1, :cond_e

    return v1

    .line 2123
    :cond_a
    iget-object v3, p1, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->d:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b

    return v1

    .line 2125
    :cond_b
    iget-boolean v2, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->g:Z

    invoke-virtual {p1}, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->isUseFerry()Z

    move-result v3

    if-eq v2, v3, :cond_c

    return v1

    .line 2127
    :cond_c
    iget v2, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->h:I

    iget v3, p1, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->h:I

    if-eq v2, v3, :cond_d

    return v1

    .line 2129
    :cond_d
    iget v2, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->j:I

    iget p1, p1, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->j:I

    if-eq v2, p1, :cond_e

    return v1

    :cond_e
    return v0
.end method

.method public getAvoidRoad()Ljava/lang/String;
    .locals 1

    .line 1859
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->f:Ljava/lang/String;

    return-object v0
.end method

.method public getAvoidpolygons()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Lcom/amap/api/services/core/LatLonPoint;",
            ">;>;"
        }
    .end annotation

    .line 1849
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->e:Ljava/util/List;

    return-object v0
.end method

.method public getAvoidpolygonsStr()Ljava/lang/String;
    .locals 8

    .line 1904
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 1905
    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->e:Ljava/util/List;

    if-eqz v1, :cond_5

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_2

    :cond_0
    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 1908
    :goto_0
    iget-object v3, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->e:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_4

    .line 1909
    iget-object v3, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->e:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    const/4 v4, 0x0

    .line 1910
    :goto_1
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_2

    .line 1911
    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/amap/api/services/core/LatLonPoint;

    .line 1912
    invoke-virtual {v5}, Lcom/amap/api/services/core/LatLonPoint;->getLongitude()D

    move-result-wide v6

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuffer;->append(D)Ljava/lang/StringBuffer;

    const-string v6, ","

    .line 1913
    invoke-virtual {v0, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1914
    invoke-virtual {v5}, Lcom/amap/api/services/core/LatLonPoint;->getLatitude()D

    move-result-wide v5

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuffer;->append(D)Ljava/lang/StringBuffer;

    .line 1915
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    if-ge v4, v5, :cond_1

    const-string v5, ";"

    .line 1916
    invoke-virtual {v0, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 1919
    :cond_2
    iget-object v3, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->e:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    if-ge v2, v3, :cond_3

    const-string v3, "|"

    .line 1920
    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1923
    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_5
    :goto_2
    const/4 v0, 0x0

    return-object v0
.end method

.method public getCarType()I
    .locals 1

    .line 1818
    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->h:I

    return v0
.end method

.method public getExclude()Ljava/lang/String;
    .locals 1

    .line 1954
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->i:Ljava/lang/String;

    return-object v0
.end method

.method public getFromAndTo()Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;
    .locals 1

    .line 1798
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    return-object v0
.end method

.method public getMode()Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;
    .locals 1

    .line 1808
    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->c:I

    invoke-static {v0}, Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;->fromValue(I)Lcom/amap/api/services/route/RouteSearchV2$DrivingStrategy;

    move-result-object v0

    return-object v0
.end method

.method public getNewEnergy()Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;
    .locals 1

    .line 1784
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->b:Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;

    return-object v0
.end method

.method public getPassedByPoints()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/amap/api/services/core/LatLonPoint;",
            ">;"
        }
    .end annotation

    .line 1839
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->d:Ljava/util/List;

    return-object v0
.end method

.method public getPassedPointStr()Ljava/lang/String;
    .locals 5

    .line 1869
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 1870
    iget-object v1, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->d:Ljava/util/List;

    if-eqz v1, :cond_3

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    .line 1873
    :goto_0
    iget-object v2, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->d:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 1874
    iget-object v2, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->d:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/services/core/LatLonPoint;

    .line 1875
    invoke-virtual {v2}, Lcom/amap/api/services/core/LatLonPoint;->getLongitude()D

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuffer;->append(D)Ljava/lang/StringBuffer;

    const-string v3, ","

    .line 1876
    invoke-virtual {v0, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 1877
    invoke-virtual {v2}, Lcom/amap/api/services/core/LatLonPoint;->getLatitude()D

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuffer;->append(D)Ljava/lang/StringBuffer;

    .line 1878
    iget-object v2, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->d:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-ge v1, v2, :cond_1

    const-string v2, ";"

    .line 1879
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1882
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_3
    :goto_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getShowFields()I
    .locals 1

    .line 1976
    iget v0, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->j:I

    return v0
.end method

.method public hasAvoidRoad()Z
    .locals 1

    .line 1941
    invoke-virtual {p0}, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->getAvoidRoad()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/amap/api/col/s/n;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public hasAvoidpolygons()Z
    .locals 1

    .line 1930
    invoke-virtual {p0}, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->getAvoidpolygonsStr()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/amap/api/col/s/n;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public hasPassPoint()Z
    .locals 1

    .line 1890
    invoke-virtual {p0}, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->getPassedPointStr()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/amap/api/col/s/n;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public hashCode()I
    .locals 3

    .line 2077
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->f:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_0
    add-int/lit8 v0, v0, 0x1f

    mul-int/lit8 v0, v0, 0x1f

    .line 2078
    iget-object v2, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->e:Ljava/util/List;

    if-nez v2, :cond_1

    const/4 v2, 0x0

    goto :goto_1

    :cond_1
    invoke-interface {v2}, Ljava/util/List;->hashCode()I

    move-result v2

    :goto_1
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    .line 2079
    iget-object v2, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    if-nez v2, :cond_2

    const/4 v2, 0x0

    goto :goto_2

    :cond_2
    invoke-virtual {v2}, Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;->hashCode()I

    move-result v2

    :goto_2
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    .line 2080
    iget v2, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->c:I

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    .line 2081
    iget-object v2, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->d:Ljava/util/List;

    if-nez v2, :cond_3

    goto :goto_3

    :cond_3
    invoke-interface {v2}, Ljava/util/List;->hashCode()I

    move-result v1

    :goto_3
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 2082
    iget v1, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->h:I

    add-int/2addr v0, v1

    return v0
.end method

.method public isUseFerry()Z
    .locals 1

    .line 2164
    iget-boolean v0, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->g:Z

    return v0
.end method

.method public setCarType(I)V
    .locals 0

    .line 2184
    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->h:I

    return-void
.end method

.method public setExclude(Ljava/lang/String;)V
    .locals 0

    .line 1967
    iput-object p1, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->i:Ljava/lang/String;

    return-void
.end method

.method public setNewEnergy(Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;)V
    .locals 0

    .line 1788
    iput-object p1, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->b:Lcom/amap/api/services/route/RouteSearchV2$NewEnergy;

    return-void
.end method

.method public setShowFields(I)V
    .locals 0

    .line 1984
    iput p1, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->j:I

    return-void
.end method

.method public setUseFerry(Z)V
    .locals 0

    .line 2174
    iput-boolean p1, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->g:Z

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    .line 2000
    iget-object v0, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->a:Lcom/amap/api/services/route/RouteSearchV2$FromAndTo;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 2001
    iget p2, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->c:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 2002
    iget-object p2, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->d:Ljava/util/List;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    .line 2003
    iget-object p2, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->e:Ljava/util/List;

    if-nez p2, :cond_0

    const/4 p2, 0x0

    .line 2004
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    goto :goto_1

    .line 2006
    :cond_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 2007
    iget-object p2, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->e:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 2008
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    goto :goto_0

    .line 2011
    :cond_1
    :goto_1
    iget-object p2, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->f:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 2012
    iget-boolean p2, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->g:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 2013
    iget p2, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->h:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 2014
    iget-object p2, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->i:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 2015
    iget p2, p0, Lcom/amap/api/services/route/RouteSearchV2$DriveRouteQuery;->j:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method

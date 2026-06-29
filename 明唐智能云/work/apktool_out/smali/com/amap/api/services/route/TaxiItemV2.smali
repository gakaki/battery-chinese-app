.class public Lcom/amap/api/services/route/TaxiItemV2;
.super Ljava/lang/Object;
.source "TaxiItemV2.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/amap/api/services/route/TaxiItemV2;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private a:Lcom/amap/api/services/core/LatLonPoint;

.field private b:Lcom/amap/api/services/core/LatLonPoint;

.field private c:F

.field private d:F

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:F

.field private h:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/services/core/LatLonPoint;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 215
    new-instance v0, Lcom/amap/api/services/route/TaxiItemV2$1;

    invoke-direct {v0}, Lcom/amap/api/services/route/TaxiItemV2$1;-><init>()V

    sput-object v0, Lcom/amap/api/services/route/TaxiItemV2;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/services/route/TaxiItemV2;->h:Ljava/util/List;

    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 200
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/services/route/TaxiItemV2;->h:Ljava/util/List;

    .line 201
    const-class v0, Lcom/amap/api/services/core/LatLonPoint;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/amap/api/services/core/LatLonPoint;

    iput-object v0, p0, Lcom/amap/api/services/route/TaxiItemV2;->a:Lcom/amap/api/services/core/LatLonPoint;

    .line 202
    const-class v0, Lcom/amap/api/services/core/LatLonPoint;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/amap/api/services/core/LatLonPoint;

    iput-object v0, p0, Lcom/amap/api/services/route/TaxiItemV2;->b:Lcom/amap/api/services/core/LatLonPoint;

    .line 203
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v0

    iput v0, p0, Lcom/amap/api/services/route/TaxiItemV2;->c:F

    .line 204
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v0

    iput v0, p0, Lcom/amap/api/services/route/TaxiItemV2;->d:F

    .line 205
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/route/TaxiItemV2;->e:Ljava/lang/String;

    .line 206
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/route/TaxiItemV2;->f:Ljava/lang/String;

    .line 207
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v0

    iput v0, p0, Lcom/amap/api/services/route/TaxiItemV2;->g:F

    .line 208
    sget-object v0, Lcom/amap/api/services/core/LatLonPoint;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/services/route/TaxiItemV2;->h:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getDestination()Lcom/amap/api/services/core/LatLonPoint;
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/amap/api/services/route/TaxiItemV2;->b:Lcom/amap/api/services/core/LatLonPoint;

    return-object v0
.end method

.method public getDistance()F
    .locals 1

    .line 55
    iget v0, p0, Lcom/amap/api/services/route/TaxiItemV2;->c:F

    return v0
.end method

.method public getDuration()F
    .locals 1

    .line 63
    iget v0, p0, Lcom/amap/api/services/route/TaxiItemV2;->d:F

    return v0
.end method

.method public getOrigin()Lcom/amap/api/services/core/LatLonPoint;
    .locals 1

    .line 39
    iget-object v0, p0, Lcom/amap/api/services/route/TaxiItemV2;->a:Lcom/amap/api/services/core/LatLonPoint;

    return-object v0
.end method

.method public getPolyline()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/amap/api/services/core/LatLonPoint;",
            ">;"
        }
    .end annotation

    .line 160
    iget-object v0, p0, Lcom/amap/api/services/route/TaxiItemV2;->h:Ljava/util/List;

    return-object v0
.end method

.method public getPrice()F
    .locals 1

    .line 142
    iget v0, p0, Lcom/amap/api/services/route/TaxiItemV2;->g:F

    return v0
.end method

.method public getmSname()Ljava/lang/String;
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/amap/api/services/route/TaxiItemV2;->e:Ljava/lang/String;

    return-object v0
.end method

.method public getmTname()Ljava/lang/String;
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/amap/api/services/route/TaxiItemV2;->f:Ljava/lang/String;

    return-object v0
.end method

.method public setDestination(Lcom/amap/api/services/core/LatLonPoint;)V
    .locals 0

    .line 97
    iput-object p1, p0, Lcom/amap/api/services/route/TaxiItemV2;->b:Lcom/amap/api/services/core/LatLonPoint;

    return-void
.end method

.method public setDistance(F)V
    .locals 0

    .line 106
    iput p1, p0, Lcom/amap/api/services/route/TaxiItemV2;->c:F

    return-void
.end method

.method public setDuration(F)V
    .locals 0

    .line 115
    iput p1, p0, Lcom/amap/api/services/route/TaxiItemV2;->d:F

    return-void
.end method

.method public setOrigin(Lcom/amap/api/services/core/LatLonPoint;)V
    .locals 0

    .line 88
    iput-object p1, p0, Lcom/amap/api/services/route/TaxiItemV2;->a:Lcom/amap/api/services/core/LatLonPoint;

    return-void
.end method

.method public setPolyline(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/services/core/LatLonPoint;",
            ">;)V"
        }
    .end annotation

    .line 169
    iput-object p1, p0, Lcom/amap/api/services/route/TaxiItemV2;->h:Ljava/util/List;

    return-void
.end method

.method public setPrice(F)V
    .locals 0

    .line 151
    iput p1, p0, Lcom/amap/api/services/route/TaxiItemV2;->g:F

    return-void
.end method

.method public setSname(Ljava/lang/String;)V
    .locals 0

    .line 124
    iput-object p1, p0, Lcom/amap/api/services/route/TaxiItemV2;->e:Ljava/lang/String;

    return-void
.end method

.method public setTname(Ljava/lang/String;)V
    .locals 0

    .line 133
    iput-object p1, p0, Lcom/amap/api/services/route/TaxiItemV2;->f:Ljava/lang/String;

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    .line 184
    iget-object v0, p0, Lcom/amap/api/services/route/TaxiItemV2;->a:Lcom/amap/api/services/core/LatLonPoint;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 185
    iget-object v0, p0, Lcom/amap/api/services/route/TaxiItemV2;->b:Lcom/amap/api/services/core/LatLonPoint;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 186
    iget p2, p0, Lcom/amap/api/services/route/TaxiItemV2;->c:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 187
    iget p2, p0, Lcom/amap/api/services/route/TaxiItemV2;->d:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 188
    iget-object p2, p0, Lcom/amap/api/services/route/TaxiItemV2;->e:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 189
    iget-object p2, p0, Lcom/amap/api/services/route/TaxiItemV2;->f:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 190
    iget p2, p0, Lcom/amap/api/services/route/TaxiItemV2;->g:F

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 191
    iget-object p2, p0, Lcom/amap/api/services/route/TaxiItemV2;->h:Ljava/util/List;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    return-void
.end method

.class public Lcom/amap/api/services/route/DriveStepV2;
.super Ljava/lang/Object;
.source "DriveStepV2.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/amap/api/services/route/DriveStepV2;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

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
            "Lcom/amap/api/services/route/RouteSearchCity;",
            ">;"
        }
    .end annotation
.end field

.field private f:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/services/route/TMC;",
            ">;"
        }
    .end annotation
.end field

.field private g:I

.field private h:Lcom/amap/api/services/route/Cost;

.field private i:Lcom/amap/api/services/route/Navi;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 241
    new-instance v0, Lcom/amap/api/services/route/DriveStepV2$1;

    invoke-direct {v0}, Lcom/amap/api/services/route/DriveStepV2$1;-><init>()V

    sput-object v0, Lcom/amap/api/services/route/DriveStepV2;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 234
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/services/route/DriveStepV2;->d:Ljava/util/List;

    .line 20
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/services/route/DriveStepV2;->e:Ljava/util/List;

    .line 21
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/services/route/DriveStepV2;->f:Ljava/util/List;

    const/4 v0, -0x1

    .line 22
    iput v0, p0, Lcom/amap/api/services/route/DriveStepV2;->g:I

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 219
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/services/route/DriveStepV2;->d:Ljava/util/List;

    .line 20
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/services/route/DriveStepV2;->e:Ljava/util/List;

    .line 21
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/services/route/DriveStepV2;->f:Ljava/util/List;

    const/4 v0, -0x1

    .line 22
    iput v0, p0, Lcom/amap/api/services/route/DriveStepV2;->g:I

    .line 220
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/route/DriveStepV2;->a:Ljava/lang/String;

    .line 221
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/route/DriveStepV2;->b:Ljava/lang/String;

    .line 222
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/route/DriveStepV2;->c:Ljava/lang/String;

    .line 223
    sget-object v0, Lcom/amap/api/services/core/LatLonPoint;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/route/DriveStepV2;->d:Ljava/util/List;

    .line 224
    sget-object v0, Lcom/amap/api/services/route/RouteSearchCity;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/route/DriveStepV2;->e:Ljava/util/List;

    .line 225
    sget-object v0, Lcom/amap/api/services/route/TMC;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/services/route/DriveStepV2;->f:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getCostDetail()Lcom/amap/api/services/route/Cost;
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/amap/api/services/route/DriveStepV2;->h:Lcom/amap/api/services/route/Cost;

    return-object v0
.end method

.method public getInstruction()Ljava/lang/String;
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/amap/api/services/route/DriveStepV2;->a:Ljava/lang/String;

    return-object v0
.end method

.method public getNavi()Lcom/amap/api/services/route/Navi;
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/amap/api/services/route/DriveStepV2;->i:Lcom/amap/api/services/route/Navi;

    return-object v0
.end method

.method public getOrientation()Ljava/lang/String;
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/amap/api/services/route/DriveStepV2;->b:Ljava/lang/String;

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

    .line 143
    iget-object v0, p0, Lcom/amap/api/services/route/DriveStepV2;->d:Ljava/util/List;

    return-object v0
.end method

.method public getRoad()Ljava/lang/String;
    .locals 1

    .line 124
    iget-object v0, p0, Lcom/amap/api/services/route/DriveStepV2;->c:Ljava/lang/String;

    return-object v0
.end method

.method public getRouteSearchCityList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/amap/api/services/route/RouteSearchCity;",
            ">;"
        }
    .end annotation

    .line 162
    iget-object v0, p0, Lcom/amap/api/services/route/DriveStepV2;->e:Ljava/util/List;

    return-object v0
.end method

.method public getStepDistance()I
    .locals 1

    .line 68
    iget v0, p0, Lcom/amap/api/services/route/DriveStepV2;->g:I

    return v0
.end method

.method public getTMCs()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/amap/api/services/route/TMC;",
            ">;"
        }
    .end annotation

    .line 181
    iget-object v0, p0, Lcom/amap/api/services/route/DriveStepV2;->f:Ljava/util/List;

    return-object v0
.end method

.method public setCostDetail(Lcom/amap/api/services/route/Cost;)V
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/amap/api/services/route/DriveStepV2;->h:Lcom/amap/api/services/route/Cost;

    return-void
.end method

.method public setInstruction(Ljava/lang/String;)V
    .locals 0

    .line 96
    iput-object p1, p0, Lcom/amap/api/services/route/DriveStepV2;->a:Ljava/lang/String;

    return-void
.end method

.method public setNavi(Lcom/amap/api/services/route/Navi;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/amap/api/services/route/DriveStepV2;->i:Lcom/amap/api/services/route/Navi;

    return-void
.end method

.method public setOrientation(Ljava/lang/String;)V
    .locals 0

    .line 115
    iput-object p1, p0, Lcom/amap/api/services/route/DriveStepV2;->b:Ljava/lang/String;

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

    .line 153
    iput-object p1, p0, Lcom/amap/api/services/route/DriveStepV2;->d:Ljava/util/List;

    return-void
.end method

.method public setRoad(Ljava/lang/String;)V
    .locals 0

    .line 134
    iput-object p1, p0, Lcom/amap/api/services/route/DriveStepV2;->c:Ljava/lang/String;

    return-void
.end method

.method public setRouteSearchCityList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/services/route/RouteSearchCity;",
            ">;)V"
        }
    .end annotation

    .line 172
    iput-object p1, p0, Lcom/amap/api/services/route/DriveStepV2;->e:Ljava/util/List;

    return-void
.end method

.method public setStepDistance(I)V
    .locals 0

    .line 77
    iput p1, p0, Lcom/amap/api/services/route/DriveStepV2;->g:I

    return-void
.end method

.method public setTMCs(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/services/route/TMC;",
            ">;)V"
        }
    .end annotation

    .line 190
    iput-object p1, p0, Lcom/amap/api/services/route/DriveStepV2;->f:Ljava/util/List;

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 206
    iget-object p2, p0, Lcom/amap/api/services/route/DriveStepV2;->a:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 207
    iget-object p2, p0, Lcom/amap/api/services/route/DriveStepV2;->b:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 208
    iget-object p2, p0, Lcom/amap/api/services/route/DriveStepV2;->c:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 209
    iget-object p2, p0, Lcom/amap/api/services/route/DriveStepV2;->d:Ljava/util/List;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    .line 210
    iget-object p2, p0, Lcom/amap/api/services/route/DriveStepV2;->e:Ljava/util/List;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    .line 211
    iget-object p2, p0, Lcom/amap/api/services/route/DriveStepV2;->f:Ljava/util/List;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    return-void
.end method

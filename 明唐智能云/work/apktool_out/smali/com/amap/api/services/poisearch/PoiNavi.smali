.class public Lcom/amap/api/services/poisearch/PoiNavi;
.super Ljava/lang/Object;
.source "PoiNavi.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/amap/api/services/poisearch/PoiNavi;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private a:Ljava/lang/String;

.field private b:Lcom/amap/api/services/core/LatLonPoint;

.field private c:Lcom/amap/api/services/core/LatLonPoint;

.field private d:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 162
    new-instance v0, Lcom/amap/api/services/poisearch/PoiNavi$1;

    invoke-direct {v0}, Lcom/amap/api/services/poisearch/PoiNavi$1;-><init>()V

    sput-object v0, Lcom/amap/api/services/poisearch/PoiNavi;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 152
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 153
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/services/poisearch/PoiNavi;->a:Ljava/lang/String;

    .line 154
    const-class v0, Lcom/amap/api/services/core/LatLonPoint;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/services/core/LatLonPoint;

    iput-object v0, p0, Lcom/amap/api/services/poisearch/PoiNavi;->b:Lcom/amap/api/services/core/LatLonPoint;

    .line 155
    const-class v0, Lcom/amap/api/services/core/LatLonPoint;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/services/core/LatLonPoint;

    iput-object v0, p0, Lcom/amap/api/services/poisearch/PoiNavi;->c:Lcom/amap/api/services/core/LatLonPoint;

    .line 156
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/services/poisearch/PoiNavi;->d:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/amap/api/services/core/LatLonPoint;Lcom/amap/api/services/core/LatLonPoint;Ljava/lang/String;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/amap/api/services/poisearch/PoiNavi;->a:Ljava/lang/String;

    .line 39
    iput-object p2, p0, Lcom/amap/api/services/poisearch/PoiNavi;->b:Lcom/amap/api/services/core/LatLonPoint;

    .line 40
    iput-object p3, p0, Lcom/amap/api/services/poisearch/PoiNavi;->c:Lcom/amap/api/services/core/LatLonPoint;

    .line 41
    iput-object p4, p0, Lcom/amap/api/services/poisearch/PoiNavi;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getEnter()Lcom/amap/api/services/core/LatLonPoint;
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/amap/api/services/poisearch/PoiNavi;->b:Lcom/amap/api/services/core/LatLonPoint;

    return-object v0
.end method

.method public getExit()Lcom/amap/api/services/core/LatLonPoint;
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/amap/api/services/poisearch/PoiNavi;->c:Lcom/amap/api/services/core/LatLonPoint;

    return-object v0
.end method

.method public getGridCode()Ljava/lang/String;
    .locals 1

    .line 115
    iget-object v0, p0, Lcom/amap/api/services/poisearch/PoiNavi;->d:Ljava/lang/String;

    return-object v0
.end method

.method public getNaviPoiID()Ljava/lang/String;
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/amap/api/services/poisearch/PoiNavi;->a:Ljava/lang/String;

    return-object v0
.end method

.method public setEnter(Lcom/amap/api/services/core/LatLonPoint;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lcom/amap/api/services/poisearch/PoiNavi;->b:Lcom/amap/api/services/core/LatLonPoint;

    return-void
.end method

.method public setExit(Lcom/amap/api/services/core/LatLonPoint;)V
    .locals 0

    .line 106
    iput-object p1, p0, Lcom/amap/api/services/poisearch/PoiNavi;->c:Lcom/amap/api/services/core/LatLonPoint;

    return-void
.end method

.method public setGridCode(Ljava/lang/String;)V
    .locals 0

    .line 125
    iput-object p1, p0, Lcom/amap/api/services/poisearch/PoiNavi;->d:Ljava/lang/String;

    return-void
.end method

.method public setNaviPoiID(Ljava/lang/String;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lcom/amap/api/services/poisearch/PoiNavi;->a:Ljava/lang/String;

    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 142
    iget-object p2, p0, Lcom/amap/api/services/poisearch/PoiNavi;->a:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 143
    iget-object p2, p0, Lcom/amap/api/services/poisearch/PoiNavi;->b:Lcom/amap/api/services/core/LatLonPoint;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 144
    iget-object p2, p0, Lcom/amap/api/services/poisearch/PoiNavi;->c:Lcom/amap/api/services/core/LatLonPoint;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 145
    iget-object p2, p0, Lcom/amap/api/services/poisearch/PoiNavi;->d:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return-void
.end method
